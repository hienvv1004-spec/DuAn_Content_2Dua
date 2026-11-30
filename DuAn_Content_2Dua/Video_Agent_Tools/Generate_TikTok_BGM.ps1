param(
  [double]$DurationSec = 92.0,
  [string]$OutBgmWav = "bgm_nostalgic.wav",
  [string]$OutWhooshWav = "sfx_whoosh.wav"
)

$cs = @"
using System;
using System.IO;

public static class AcousticSynth {
  const int SR = 48000;

  static void WriteWav(string path, float[] left, float[] right) {
    int n = left.Length;
    using (var bw = new BinaryWriter(File.Create(path))) {
      bw.Write(System.Text.Encoding.ASCII.GetBytes("RIFF"));
      bw.Write(36 + n * 4);
      bw.Write(System.Text.Encoding.ASCII.GetBytes("WAVE"));
      bw.Write(System.Text.Encoding.ASCII.GetBytes("fmt "));
      bw.Write(16);
      bw.Write((short)1); // PCM
      bw.Write((short)2); // Stereo
      bw.Write(SR);
      bw.Write(SR * 4);
      bw.Write((short)4);
      bw.Write((short)16);
      bw.Write(System.Text.Encoding.ASCII.GetBytes("data"));
      bw.Write(n * 4);
      for (int i = 0; i < n; i++) {
        float l = Math.Max(-0.98f, Math.Min(0.98f, left[i]));
        float r = Math.Max(-0.98f, Math.Min(0.98f, right[i]));
        bw.Write((short)(l * 32767f));
        bw.Write((short)(r * 32767f));
      }
    }
  }

  // Soft warm nylon/acoustic plucked note using Karplus-Strong physical string modeling
  static void AddPluck(float[] L, float[] R, double startSec, double freq, double durSec, float amp, float pan, Random rng) {
    int start = (int)(startSec * SR);
    int len = (int)(durSec * SR);
    if (start >= L.Length) return;
    int period = Math.Max(20, (int)Math.Round(SR / freq));
    float[] buf = new float[period];
    // Warm filtered noise excitation (nylon finger pluck)
    float prev = 0f;
    for (int i = 0; i < period; i++) {
      float w = (float)(rng.NextDouble() * 2.0 - 1.0);
      prev = 0.72f * prev + 0.28f * w;
      buf[i] = prev;
    }
    // Remove DC
    float mean = 0f;
    for (int i = 0; i < period; i++) mean += buf[i];
    mean /= period;
    for (int i = 0; i < period; i++) buf[i] -= mean;

    float gL = amp * (float)Math.Cos((pan + 1.0) * Math.PI * 0.25);
    float gR = amp * (float)Math.Sin((pan + 1.0) * Math.PI * 0.25);
    int idx = 0;
    float decay = 0.9968f;
    for (int i = 0; i < len && (start + i) < L.Length; i++) {
      int next = (idx + 1) % period;
      float val = buf[idx];
      // Soft nylon damping filter
      buf[idx] = decay * (0.5f * val + 0.5f * buf[next]);
      idx = next;
      float env = 1f;
      if (i < 160) env = i / 160f;
      if (i > len - 2400) env *= Math.Max(0f, (len - i) / 2400f);
      float s = val * env;
      L[start + i] += s * gL;
      R[start + i] += s * gR;
    }
  }

  // Warm felt piano note (soft fundamental + gentle 2nd/3rd harmonics)
  static void AddFeltPiano(float[] L, float[] R, double startSec, double freq, double durSec, float amp, float pan) {
    int start = (int)(startSec * SR);
    int len = (int)(durSec * SR);
    if (start >= L.Length) return;
    float gL = amp * (float)Math.Cos((pan + 1.0) * Math.PI * 0.25);
    float gR = amp * (float)Math.Sin((pan + 1.0) * Math.PI * 0.25);
    double w1 = 2.0 * Math.PI * freq / SR;
    for (int i = 0; i < len && (start + i) < L.Length; i++) {
      double t = (double)i / SR;
      double attack = (i < 480) ? (i / 480.0) : 1.0;
      double d1 = Math.Exp(-t * 1.15);
      double d2 = Math.Exp(-t * 2.4);
      double d3 = Math.Exp(-t * 4.2);
      double s = (Math.Sin(w1 * i) * d1 + 0.28 * Math.Sin(w1 * 2.0 * i) * d2 + 0.08 * Math.Sin(w1 * 3.0 * i) * d3) * attack;
      if (i > len - 3600) s *= Math.Max(0.0, (len - i) / 3600.0);
      L[start + i] += (float)s * gL;
      R[start + i] += (float)s * gR;
    }
  }

  public static void GenerateBgm(string path, double totalSec) {
    int n = (int)(totalSec * SR);
    float[] L = new float[n];
    float[] R = new float[n];
    var rng = new Random(2027);

    // Classic warm Vietnamese TikTok nostalgia progression at 78 BPM:
    // Cadd9 -> G/B -> Am7 -> Fmaj7 (in C major, super cozy & emotional!)
    double beat = 60.0 / 78.0; // ~0.769s per beat
    double bar = beat * 4.0;   // ~3.077s per bar

    double[][] chords = new double[][] {
      new double[] { 130.81, 196.00, 261.63, 293.66, 329.63 }, // Cadd9: C3 G3 C4 D4 E4
      new double[] { 123.47, 196.00, 246.94, 293.66, 392.00 }, // G/B:   B2 G3 B3 D4 G4
      new double[] { 110.00, 196.00, 220.00, 261.63, 329.63 }, // Am7:   A2 G3 A3 C4 E4
      new double[] {  87.31, 174.61, 220.00, 261.63, 329.63 }  // Fmaj7: F2 F3 A3 C4 E4
    };
    double[] melody = new double[] {
      523.25, 493.88, 392.00, 440.00, // C5 B4 G4 A4
      587.33, 523.25, 493.88, 392.00, // D5 C5 B4 G4
      523.25, 440.00, 392.00, 329.63, // C5 A4 G4 E4
      440.00, 523.25, 493.88, 392.00  // A4 C5 B4 G4
    };

    int totalBars = (int)Math.Ceiling(totalSec / bar);
    for (int b = 0; b < totalBars; b++) {
      double t0 = b * bar;
      double[] ch = chords[b % 4];
      // Warm felt piano root + chord pad on beat 1
      AddFeltPiano(L, R, t0, ch[0], bar * 1.05, 0.22f, -0.15f);
      AddFeltPiano(L, R, t0 + 0.03, ch[2], bar * 0.95, 0.14f, 0.15f);
      AddFeltPiano(L, R, t0 + 0.06, ch[4], bar * 0.90, 0.11f, 0.25f);

      // Fingerpicked acoustic guitar arpeggio (gentle 8th-note pattern)
      int[] pat = new int[] { 0, 1, 2, 4, 3, 2, 1, 3 };
      for (int step = 0; step < 8; step++) {
        double ts = t0 + step * (beat * 0.5) + (rng.NextDouble() * 0.012);
        float a = (step == 0) ? 0.28f : ((step % 2 == 0) ? 0.22f : 0.16f);
        float pan = (step % 2 == 0) ? -0.25f : 0.25f;
        AddPluck(L, R, ts, ch[pat[step]], beat * 2.2, a, pan, rng);
      }

      // Delicate felt piano top melody (enters from bar 2 onward, sparse & emotional)
      if (b >= 1) {
        double m1 = melody[(b * 2) % melody.Length];
        double m2 = melody[(b * 2 + 1) % melody.Length];
        AddFeltPiano(L, R, t0 + beat * 1.0, m1, beat * 2.2, 0.13f, 0.18f);
        if (b % 2 == 1) {
          AddFeltPiano(L, R, t0 + beat * 2.5, m2, beat * 1.8, 0.10f, -0.18f);
        }
      }
    }

    // Simple warm stereo room reverb (2 gentle feedback comb delays)
    int d1 = (int)(0.047 * SR), d2 = (int)(0.071 * SR);
    float[] rL = new float[n], rR = new float[n];
    for (int i = 0; i < n; i++) {
      float wetL = (i >= d1 ? rL[i - d1] * 0.36f : 0f) + (i >= d2 ? rR[i - d2] * 0.22f : 0f);
      float wetR = (i >= d2 ? rR[i - d2] * 0.36f : 0f) + (i >= d1 ? rL[i - d1] * 0.22f : 0f);
      rL[i] = L[i] + wetL;
      rR[i] = R[i] + wetR;
    }

    // Gentle low-pass warmth + normalize to smooth -12dB peak + fade in/out
    float lpL = 0f, lpR = 0f, maxA = 0.001f;
    for (int i = 0; i < n; i++) {
      lpL = 0.65f * lpL + 0.35f * rL[i];
      lpR = 0.65f * lpR + 0.35f * rR[i];
      rL[i] = lpL; rR[i] = lpR;
      maxA = Math.Max(maxA, Math.Max(Math.Abs(lpL), Math.Abs(lpR)));
    }
    float norm = 0.45f / maxA;
    int fadeIn = (int)(1.2 * SR), fadeOut = (int)(2.5 * SR);
    for (int i = 0; i < n; i++) {
      float f = 1f;
      if (i < fadeIn) f = (float)i / fadeIn;
      if (i > n - fadeOut) f *= Math.Max(0f, (float)(n - i) / fadeOut);
      rL[i] *= norm * f;
      rR[i] *= norm * f;
    }
    WriteWav(path, rL, rR);
  }

  public static void GenerateWhoosh(string path) {
    int n = (int)(0.42 * SR);
    float[] L = new float[n], R = new float[n];
    var rng = new Random(99);
    float lp = 0f;
    for (int i = 0; i < n; i++) {
      double p = (double)i / n;
      double env = Math.Sin(p * Math.PI);
      env = env * env;
      float alpha = (float)(0.03 + 0.22 * Math.Sin(p * Math.PI));
      float w = (float)(rng.NextDouble() * 2.0 - 1.0);
      lp = lp + alpha * (w - lp);
      float s = lp * (float)env * 0.32f;
      L[i] = s * (float)(1.0 - 0.3 * p);
      R[i] = s * (float)(0.7 + 0.3 * p);
    }
    WriteWav(path, L, R);
  }
}
"@

Add-Type -TypeDefinition $cs -Language CSharp
[AcousticSynth]::GenerateBgm($OutBgmWav, $DurationSec)
[AcousticSynth]::GenerateWhoosh($OutWhooshWav)
Write-Output "Generated BGM: $OutBgmWav ($([math]::Round((Get-Item $OutBgmWav).Length/1MB,2)) MB)"
Write-Output "Generated SFX: $OutWhooshWav ($((Get-Item $OutWhooshWav).Length) bytes)"
