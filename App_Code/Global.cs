using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Net;
using System.Net.Mail;

/// <summary>
/// Summary description for MF
/// </summary>
public class Global
{
    public string SendEmailWithPdf(string mailTo, string Subject, string message)
    {
        try
        {
            MailMessage mail = new MailMessage();
            mail.From = new MailAddress("customercare@23uforever.com", "23UForever");
            mail.To.Add(mailTo);
            mail.Subject = Subject;
            mail.IsBodyHtml = true;
            mail.Body = message;

            SmtpClient smtp = new SmtpClient("smtp.office365.com", 587);

            smtp.Credentials = new NetworkCredential(
                "ankit@23uforever.com",
                "ankit@2026"
            );

            smtp.EnableSsl = true;
            ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
            smtp.Send(mail);
            return "Verification Code";
        }
        catch (Exception ex)
        {
            string error = ex.ToString();
            return error;
        }
    }

}