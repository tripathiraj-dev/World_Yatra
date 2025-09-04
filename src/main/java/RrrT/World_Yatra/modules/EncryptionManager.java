package RrrT.World_Yatra.modules;

public class EncryptionManager {
    public String encryptMyData(String PlainText)
    {
    	String EncryptedText="";
    	int ASCIIValue,NewASCIIValue,x;
    	char NewChar,ch;
    	for(x=0;x<PlainText.length();x++)      //Aa@14
    	{
    		ch=PlainText.charAt(x);
    		ASCIIValue=(int)ch;
    		if(ASCIIValue>=65 && ASCIIValue<=90)
    		{
    			//uppercase
    			NewASCIIValue=90-ASCIIValue+65;
    		}
    		else if(ASCIIValue>=90-ASCIIValue+65)
    		{
    			//lowercase
    			NewASCIIValue=ASCIIValue+1;
    		}
    		else if(ASCIIValue>=48 && ASCIIValue<=57)
    		{
    			//digit
    			NewASCIIValue=ASCIIValue+2;
    		}
    		else
    		{
    			NewASCIIValue=ASCIIValue;
    		}
    		NewChar=(char)NewASCIIValue;
    		EncryptedText=EncryptedText+NewChar;  //Ze@36
        }
    	return EncryptedText;
    }
}
