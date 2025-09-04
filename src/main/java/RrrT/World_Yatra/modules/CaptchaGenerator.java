package RrrT.World_Yatra.modules;

import java.awt.Color;
import java.awt.Font;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.IOException;
import java.io.OutputStream;
import javax.imageio.ImageIO;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class CaptchaGenerator
 */
public class CaptchaGenerator extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CaptchaGenerator() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
	    //step1: Get random characters
		CodeGenerator cg=new CodeGenerator();
		String code=cg.generateRandomCode();
		//step2: Store code in session to check later on
		HttpSession ses=request.getSession();
		ses.setAttribute("GeneratedCode", code);
		//step3: create a new blank image in buffered memory
		BufferedImage bi=new BufferedImage(140,35,BufferedImage.TYPE_INT_RGB);
		//step4: get pixels of that image in graphics from to perform updation
		Graphics2D gr=bi.createGraphics();
		//step5: Setting a color to write something on image.
		gr.setColor(Color.LIGHT_GRAY);
		gr.setBackground(Color.WHITE);
		//step 6: Filling te background color
		gr.fillRect(0, 0, 140, 35);
		//step 7: Drawing the  border in image
		gr.setColor(Color.YELLOW);
		gr.drawRect(2, 1, 134, 33);
		//step 8: Setting and applying font
		Font ft=new Font("cursive",Font.ITALIC,20);
		gr.setFont(ft);
		//step 9: Setting color and writing captcha  code in image
		gr.setColor(Color.BLUE);
		gr.drawString(code,28,25);
		gr.dispose();  //release the memory
		//step 10: Getting object of output stream  to print image in output
		OutputStream ops=response.getOutputStream();
		//step 11: printing image in output
		ImageIO.write(bi, "jpg", ops);
		//Step 12: closing the output stream
		ops.close();
	}	
}














