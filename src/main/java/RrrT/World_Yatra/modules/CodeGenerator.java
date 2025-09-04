package RrrT.World_Yatra.modules;
import java.util.Random;
public class CodeGenerator 
{
    public String generateRandomCode()
     {
    	 Random r=new Random();
    	 String AllChars="ABCDEFGHIJKLMNOPQRSTUVWXYZ123456789abcdefghijklmnopqrstuvwxyz";
    	 int len,x;
    	 char ch;
    	 String Code="";
    	 len=AllChars.length();
    	 for(x=1;x<=6;x++)
    	 {
    		 int rand_index=r.nextInt(len);
    		 ch=AllChars.charAt(rand_index);
    		 Code=Code+ch;
    	 }
    	 return Code;
     }
}
