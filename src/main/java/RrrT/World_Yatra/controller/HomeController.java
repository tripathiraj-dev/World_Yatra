package RrrT.World_Yatra.controller;

import java.io.FileOutputStream;
import java.sql.ResultSet;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;
import org.springframework.web.servlet.ModelAndView;

import RrrT.World_Yatra.modules.CodeGenerator;
import RrrT.World_Yatra.modules.DBManager;
import RrrT.World_Yatra.modules.EncryptionManager;
import RrrT.World_Yatra.modules.Mailer;
import RrrT.World_Yatra.modules.UserMaster;


@Controller
public class HomeController {

	@RequestMapping(value="/")
	public ModelAndView open_home()
	{
		String command="Select *from tbl_events order by eventid desc";
		DBManager dm=new DBManager();
		ResultSet rs=dm.executeMySelect(command);
		ModelAndView mv=new ModelAndView();
		mv.setViewName("home");
		mv.addObject("noti",rs);
		return mv;
	
	}
	@RequestMapping(value="/home")
	public ModelAndView open_homepage()
	{
		return new ModelAndView("home");
	}
	

	@RequestMapping(value="/userblogs")
	public ModelAndView open_userblogs()
	{
		String command="Select *from tbl_blog order by blogid desc";
		DBManager dm=new DBManager();
		ResultSet rs=dm.executeMySelect(command);
		ModelAndView mv=new ModelAndView();
		mv.setViewName("userblogs");
		mv.addObject("result",rs);
		return mv;
	}
	@RequestMapping(value="/AboutUS")
	public ModelAndView open_about()
	{
		return new ModelAndView("AboutUS");
	}
	@RequestMapping(value="/contact")
	public ModelAndView open_contact()
	{
		return new ModelAndView("contact");
	}
	@RequestMapping(value="/login")
	public ModelAndView open_login()
	{
		return new ModelAndView("login");
	}
	@RequestMapping(value="/honeymoon")
	public ModelAndView open_honeymoon()
	{
		return new ModelAndView("honeymoon");
	}
	@RequestMapping(value="/international")
	public ModelAndView open_international()
	{
		return new ModelAndView("international");
	}
	@RequestMapping(value="/wedding")
	public ModelAndView open_wedding()
	{
		return new ModelAndView("wedding");
	}
	@RequestMapping(value="/destination")
	public ModelAndView open_destination()
	{
		return new ModelAndView("destination");
	}
	@RequestMapping(value="/family")
	public ModelAndView open_family()
	{
		return new ModelAndView("family");
	}
	@RequestMapping(value="/holistic")
	public ModelAndView open_holistic()
	{
		return new ModelAndView("holistic");
	}
	@RequestMapping(value="/registration")
	public ModelAndView open_registration()
	{
		return new ModelAndView("registration");
	}
	@RequestMapping(value="/devloper")
	public ModelAndView open_devloper()
	{
		return new ModelAndView("devloper");
	}
	@RequestMapping(value = "/register", method = RequestMethod.POST)
	public ModelAndView save_register(
	        @ModelAttribute UserMaster um,
	        @RequestParam String Captcha,
	        HttpSession ses,
	        @RequestParam CommonsMultipartFile userphoto,
	        @RequestParam String password,
	        @RequestParam String confirm) {

	    String message = "";
	    ModelAndView mv = new ModelAndView();
	    try {
	        Object captchaObj = ses.getAttribute("GeneratedCode");

	        if (captchaObj == null) {
	            message = "Captcha code not found. Please refresh and try again.";
	        } else {
	            String c_code = captchaObj.toString();

	            if (!c_code.equals(Captcha)) {
	                message = "Invalid Captcha Code. Please try again.";
	            } else if (!password.equals(confirm)) {
	                message = "Password and Confirm Password must be same.";
	            } else {
	                // Set password in UserMaster
	                um.setPassword(password);

	                // Start file upload
	                long file_size = userphoto.getSize();
	                if (file_size > 0) {
	                    CodeGenerator cg = new CodeGenerator();
	                    String file_name = cg.generateRandomCode() + "_" + userphoto.getOriginalFilename();
	                    String ext = file_name.substring(file_name.lastIndexOf(".")).toUpperCase();

	                    if (ext.equals(".JPG") || ext.equals(".PNG") || ext.equals(".JPEG")) {
	                        String folder_path = ses.getServletContext().getRealPath("/resources/User_Pics");
	                        byte[] file_bytes = userphoto.getBytes();
	                        FileOutputStream fos = new FileOutputStream(folder_path + "/" + file_name);
	                        fos.write(file_bytes);
	                        fos.close();

	                        um.setSetpicfilename(file_name);

	                        // Insert into database
	                        String CommandText = "INSERT INTO tbl_registration(name, gender, email, mob_no, state, address, pincode, frequancy, f_location, pic_file_name) "
	                                + "VALUES('" + um.getName() + "','" + um.getGender() + "','" + um.getEmail() + "','" + um.getMobile() + "','" + um.getState() + "','" + um.getAddress() + "',"
	                                + "'" + um.getPincode() + "','" + um.getFrequency() + "','" + um.getFavlocation() + "','" + um.getSetpicfilename() + "')";

	                        System.out.println("Executing SQL: " + CommandText); // Debugging line
	                        DBManager dm = new DBManager();
	                        boolean result = dm.executeMyInsertUpdateOrDelete(CommandText);

	                        if (result) 
	                        {
	                        	EncryptionManager em=new EncryptionManager();
	                        	String epass=em.encryptMyData(password);
	                        	CommandText="Insert into tbl_login values('"+um.getEmail()+"','"+epass+"','USER')";
	                        	result=dm.executeMyInsertUpdateOrDelete(CommandText);
	                        	if(result==true)
	                            message = "Thanks for joining us. Your Registration is Completed.";
	                        	String mail_msg="Hi"+um.getName()+",Congratulations! you are  registered successfully.We will get back to you shortly.__________From-WorldYatra";
	                            Mailer m=new Mailer();
	                        	m.sendEmail(um.getEmail()," Your Registration Complete",mail_msg);
	                        } else {
	                            message = "Sorry! Unable to save your record.";
	                        }
	                    } else {
	                        message = "Invalid file type. Please upload .JPG, .JPEG, or .PNG only.";
	                    }
	                } else {
	                    message = "Please choose your photo.";
	                }
	            }
	        }
	    } catch (Exception e) {
	        System.out.println("Error: " + e.getMessage());
	        message = "Due to some technical issue, we are unable to save your data.";
	    }

	    mv.setViewName("registration");
	    mv.addObject("msg", message);
	    return mv;
	}

	@RequestMapping(value="/saveenquiry")
	public ModelAndView save_enquiry(@RequestParam String name,@RequestParam String email,@RequestParam String mobno,@RequestParam String query)
	{
		String command="Insert into tbl_enquiry(name,mobno,email,query) values('"+name+"','"+mobno+"','"+email+"','"+query+"')";
		DBManager dm=new DBManager();
		boolean r=dm.executeMyInsertUpdateOrDelete(command);
		String message=r==true?"Thanks for your enquiry. We will contact you soon.":"Sorry! unable to save your enquiry.";
		//Start: Send email alert
		if(r==true)
		{
			String mail_msg="Hi"+name+
					",Thanks for your enquiry. We will get back to you shortly.<br><br>From-WorldYatra";
			Mailer m=new Mailer();
			m.sendEmail(email,"Thanks for Enquiry", mail_msg);
			
		}
		//End: Send Email elert
		ModelAndView mv=new ModelAndView();
		mv.setViewName("home");
		mv.addObject("msg",message);
		return mv;
	}
	@RequestMapping(value="/processlogin")
	public ModelAndView validate_login(@RequestParam String userid,@RequestParam String pass,@RequestParam String usertype,HttpSession ses)
	{
		EncryptionManager em=new EncryptionManager();
		String epass=em.encryptMyData(pass);
		String command="Select *from tbl_login where userid='"+userid+"' and pass='"+epass+"'";
		DBManager dm=new DBManager();
		ResultSet rs=null;
		String message="";
		try
		{
			rs=dm.executeMySelect(command);
			if(rs.next()==true)
			{
				String ut=rs.getString("user_type").toUpperCase().trim();
				if(usertype.toUpperCase().trim().equals(ut)==true)
				{
					if(ut.equals("ADMIN")==true)
					{
						//redirect to admin zone
						ses.setAttribute("adminid", userid);
						return new ModelAndView("redirect:admin/dashboard");
						
					}
					else
					{
						//redirect  to user zone.
						ses.setAttribute("userid", userid);
						return new ModelAndView("redirect:user/welcome");
					}
					
				}
				else
				{
						//redirect to user zone
					message="Invalid userid or password. Please try again.";
					
				}
			}
				
		}
		catch (Exception e) {
				message="Sorry! due to some technical errors we are unable to process your request.";
				
			}
			ModelAndView mv=new ModelAndView();
			mv.setViewName("login");
			mv.addObject("msg",message);
			return mv;
		}
}
