using System;
using System.IO;
using System.Text;

// Double local sans accès réseau. Chaque appel consomme une réponse de la file.
internal static class FauxGitHub
{
    private static int Main(string[] args)
    {
        var root = AppDomain.CurrentDomain.BaseDirectory;
        var utf8 = new UTF8Encoding(false, true);
        var log = Path.Combine(root, "appels");
        var index = File.Exists(log) ? File.ReadAllLines(log).Length : 0;
        File.AppendAllText(log, string.Join(" ", args) + "\n", utf8);
        using (var input = File.Create(Path.Combine(root, index + ".json")))
            Console.OpenStandardInput().CopyTo(input);

        var queue = File.ReadAllLines(Path.Combine(root, "reponses"), utf8);
        if (index >= queue.Length) return 90;
        var response = queue[index].Split(new[] { '|' }, 2);
        int status = int.Parse(response[0]);
        var bytes = utf8.GetBytes(response[1]);
        var stream = status == 0 ? Console.OpenStandardOutput() : Console.OpenStandardError();
        stream.Write(bytes, 0, bytes.Length);
        return status;
    }
}
