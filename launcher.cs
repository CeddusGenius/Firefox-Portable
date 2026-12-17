using System;
using System.Diagnostics;
using System.IO;
using System.Windows.Forms;

class Program
{
    static void Main(string[] args)
    {
        string baseDir = AppDomain.CurrentDomain.BaseDirectory;
        string appExe = Path.Combine(baseDir, @"App\firefox.exe");
        string dataDir = Path.Combine(baseDir, "Data");

        string profileDir = Path.Combine(dataDir, "Profile");
        string roamingDir = Path.Combine(dataDir, "Roaming");
        string localDir = Path.Combine(dataDir, "Local");
        string tempDir = Path.Combine(dataDir, "Temp");

        Directory.CreateDirectory(profileDir);
        Directory.CreateDirectory(roamingDir);
        Directory.CreateDirectory(localDir);
        Directory.CreateDirectory(tempDir);

        if (!File.Exists(appExe))
        {
            MessageBox.Show("Introuvable : " + appExe, "Firefox Portable", MessageBoxButtons.OK, MessageBoxIcon.Error);
            return;
        }

        // Force le profil local, autorise les instances multiples (-no-remote) et transmet les URL/fichiers glissés
        string passedArgs = string.Format("-no-remote -profile \"{0}\"", profileDir);
        foreach (string arg in args)
        {
            passedArgs += string.Format(" \"{0}\"", arg);
        }

        ProcessStartInfo psi = new ProcessStartInfo(appExe, passedArgs);
        psi.WorkingDirectory = Path.GetDirectoryName(appExe);
        psi.UseShellExecute = false;

        psi.EnvironmentVariables["APPDATA"] = roamingDir;
        psi.EnvironmentVariables["LOCALAPPDATA"] = localDir;
        psi.EnvironmentVariables["TEMP"] = tempDir;
        psi.EnvironmentVariables["TMP"] = tempDir;

        Process.Start(psi);
    }
}
