package RrrT.World_Yatra.modules;

import java.util.Properties;

import org.springframework.mail.MailSender;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSenderImpl;

public class Mailer 
{
  private String MyEmailId;
  private String MyAppPassword;
  public Mailer()
  {
	  MyEmailId="rt13115@gmail.com";
	  MyAppPassword="jmjcptgtpwmwphck";
  }
  public boolean sendEmail(String SendTo,String Subject,String Message)
  {
	  boolean res;
	  try
	  {
		  //Step-1: Setting properties
		  Properties p=new Properties();
		  p.put("mail.smtp.host", "smtp.gmail.com");
		  p.put("mail.smtp.port", 465);
		  p.put("mail.smtp.auth", "true");
		  p.put("mail.smtp.socketFactory.class", "javax.net.ssl.SSLSocketFactory");
		  //step 2: create object of java mail sender impl
		  JavaMailSenderImpl ji=new JavaMailSenderImpl();
		  ji.setUsername(MyEmailId);
		  ji.setPassword(MyAppPassword);
		  ji.setJavaMailProperties(p);
		  //Step 3: 
		  MailSender ms=ji;
		  //step 4: send msg
		  SimpleMailMessage sm=new SimpleMailMessage();
		  sm.setTo(SendTo);
		  sm.setSubject(Subject);
		  sm.setText(Message);
		  sm.setFrom(MyEmailId);
		  //Step:5
		  ms.send(sm);
		  res=true;	  
	  }
	  catch(Exception e)
	  {
		  res=false;
		  System.out.println("Error in Email Sending: "+e.getMessage());
	  }
	  return res;
  }
}
