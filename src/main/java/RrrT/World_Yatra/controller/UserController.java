package RrrT.World_Yatra.controller;

import java.io.FileOutputStream;
import java.sql.ResultSet;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;
import org.springframework.web.servlet.ModelAndView;

import RrrT.World_Yatra.modules.DBManager;
import RrrT.World_Yatra.modules.EncryptionManager;

@Controller
public class UserController 
{
	DBManager dm=new DBManager();
	String CommandText="";
	String msg="";
	
	@RequestMapping("/user/welcome")
	  public ModelAndView open_welcome(HttpSession ses)
	  {
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		  return new ModelAndView("user/welcome");
	  }
	@RequestMapping("/user/changepass")
	  public ModelAndView open_changepss(HttpSession ses)
	  {
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		  return new ModelAndView("user/changepass");
	  }
	@RequestMapping("/user/feedback")
	  public ModelAndView open_feedback(HttpSession ses)
	  {
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		  return new ModelAndView("user/feedback");
	  }
	@RequestMapping("/user/managebookings")
	  public ModelAndView open_managebookings(HttpSession ses)
	  {
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		  return new ModelAndView("user/managebookings");
	  }
	@RequestMapping("/user/submitcomplaint")
	  public ModelAndView open_submitcomplaint(HttpSession ses)
	  {
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		  return new ModelAndView("user/submitcomplaint");
	  }
	@RequestMapping(value="/user/savecomplaint", method=RequestMethod.POST)
	public ModelAndView open_save_comp(@RequestParam String subject,
			@RequestParam String message,HttpSession ses)
	{ 
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		String msg="";
	
	try
	{
		//read uid from session
		String uid=ses.getAttribute("userid").toString();
		DBManager dm=new DBManager();
		String command="insert into tbl_complain(userid,subject,complain_msg) values('"+uid+"','"+subject+"','"+message+"')";
		boolean r=dm.executeMyInsertUpdateOrDelete(command);
		msg=r==true?"Your Complain Submitted Successfully ,Thanks !":"Sorry ! unable to Saved Complain";
	}catch(Exception e)
	{
		System.out.println("Error: "+e.getMessage());
	}
	ModelAndView mv=new ModelAndView();
	mv.setViewName("/user/submitcomplaint");
	mv.addObject("res",msg);
		return mv;
	}
	@RequestMapping("/user/writeblog")
	  public ModelAndView open_blog_write(HttpSession ses)
	  {
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		  return new ModelAndView("user/writeblog");
	  }
	@RequestMapping(value="/user/saveblog",method=RequestMethod.POST)
	  public ModelAndView save_blog(@RequestParam String location,@RequestParam String traveldate,
			  @RequestParam String title, @RequestParam String content,
			  @RequestParam CommonsMultipartFile travel_pic,
			  HttpSession ses)
	  {
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		String result="";
		try
		{
			 //save file
			long fsize=travel_pic.getSize();
			if(fsize>0)
			{
			    String file_name=travel_pic.getOriginalFilename();
			    String ext=file_name.substring(file_name.lastIndexOf('.')).toUpperCase();
			    if(ext.equals(".PNG") || ext.equals(".JPG") || ext.equals(".JPEG")) 
			    {
			    	String fpath=ses.getServletContext().getRealPath("/resources/travel_pics");
			    	FileOutputStream fos=new FileOutputStream(fpath+"/"+file_name);
			    	byte []fbyte=travel_pic.getBytes();
			    	fos.write(fbyte);
			    	fos.close();
			    	//db close
			    	String uid=ses.getAttribute("userid").toString();
			    	String command="insert into tbl_blog(userid,location,travel_date,title,content,photo_file) values('"+uid+"','"+location+"','"+traveldate+"','"+title+"','"+content+"','"+file_name+"')";
			    	DBManager dm=new DBManager();
			    	boolean b=dm.executeMyInsertUpdateOrDelete(command);
			    	result=b==true?"Thanks for Writing blog, Your Blog saved successfully":"Sorry! Unable to save your blog";
			    }
			    else
			    {
			    	result="Invalid file type. Please choose a picture";
			    }
			}
		
			else
			{
				result="Please choose a picture.";
			}
		}
		catch(Exception e) 
		{
			System.out.println("Error: "+e.getMessage());
			result="Sorry! unable to submit your blog.";
		}
		ModelAndView mv=new ModelAndView();
		mv.setViewName("user/writeblog");
		mv.addObject("msg",result);
		return mv;
	  }
	@RequestMapping("/user/viewpackages")
	  public ModelAndView open_viewpackages(HttpSession ses)
	  {
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		  return new ModelAndView("user/viewpackages");
	  }

	@RequestMapping(value="/user/savefeedback", method=RequestMethod.POST)
	public ModelAndView save_feedback(@RequestParam String Subject,@RequestParam String FeedMsg,
			HttpSession ses)
	{
		 if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		String msg="";
		try
		{
			//read uid from session
			String uid=ses.getAttribute("userid").toString();
			DBManager dm=new DBManager();
			String command="insert into tbl_feedback(userid,title,feed_msg) values('"+uid+"','"+
			    Subject+"','"+FeedMsg+"')";
			boolean r=dm.executeMyInsertUpdateOrDelete(command);
			msg=r==true?"Feedback Successfully saved. Thanks.":"Sorry! Unable to save your feedback.";
		}catch(Exception e)
		{
			System.out.println("Error: "+e.getMessage());
			msg="dua to some technical errors, your feedback is not saved.";
		}
		ModelAndView mv=new ModelAndView();
		mv.setViewName("/user/feedback");
		mv.addObject("msg",msg);
		return mv;
		
	}
	
	  @RequestMapping("/user/updatepass")
	  public ModelAndView update_userpass(@RequestParam String cur_pass,
			  @RequestParam String new_pass,@RequestParam String conf_pass,HttpSession ses)
	  
	  {
		  if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		  if(new_pass.equals(conf_pass)==true)
		  {
		  String uid=ses.getAttribute("userid").toString();
		  EncryptionManager em=new EncryptionManager();
		  String e_curpass=em.encryptMyData(cur_pass);
		  
		  CommandText="Select *from tbl_login where userid='"+uid+"' and pass='"+e_curpass+"'";
		  ResultSet rs=null;
		 try
		 {
			 //validation current pass
			 rs=dm.executeMySelect(CommandText);
			 if(rs.next()==true)
			 {
				 //updating password
				 String e_newpass=em.encryptMyData(new_pass);
				 CommandText="Update tbl_login set pass='"+e_newpass+"' where userid='"+uid+"'";
				 boolean res=dm.executeMyInsertUpdateOrDelete(CommandText);
				 msg=res==true?"Your Password is update successfully.":
					 "Sorry! unable to update your password.";
			 }
			 else
			 {
				 msg="Invalid current password. Please try again.";
			 }
		 }
		 catch(Exception e) {
			 System.out.println("Error: "+e.getMessage());
			 msg="Sorry! Dua to some technical errors, we are unable to update your password.";
			
		 }
	  }
	  else
	  {
		  msg="New password and confirm password must be same.";
		  
	  }
	  ModelAndView mv=new ModelAndView();
	  mv.setViewName("/user/changepass"); //page name
	  mv.addObject("msg",msg);
	  return mv;
	}
	  //for logout
	  @RequestMapping("/user/logout")
	  public ModelAndView logout(HttpSession ses)
	  {
		  if(ses.getAttribute("userid")==null)
			  return new ModelAndView("redirect:/login");
		  ses.removeAttribute("userid");
		  ses.invalidate();
		  return new ModelAndView("redirect:/login"); //url of login page in homecontroller
	  }
		@RequestMapping("/user/bookpackage")
		  public ModelAndView book
		  (HttpSession ses)
		  {
			  if(ses.getAttribute("userid")==null)
				  return new ModelAndView("redirect:/login");
			  return new ModelAndView("user/bookpackage");
		  }
	

		@RequestMapping(value="/user/packages")
		public ModelAndView packages()
		{
			String command="Select *from tbl_addpkg order by add_on desc";
			DBManager dm=new DBManager();
			ResultSet rs=dm.executeMySelect(command);
			ModelAndView mv=new ModelAndView();
			mv.setViewName("user/packages");
			mv.addObject("result",rs);
			return mv;
		}
		@RequestMapping(value="/user/SubmitBooking", method=RequestMethod.POST)
		public ModelAndView open_save_book(@RequestParam String pkgId,
				@RequestParam String travel_date,
				@RequestParam String remark,@RequestParam String adult,HttpSession ses)
		{ String msg="";
		
		try
		{
			//read uid from session
			String uid=ses.getAttribute("userid").toString();
			DBManager dm=new DBManager();
			String command="insert into tbl_userbooking(pkg_id,userid,start_date,adults,remark) values('"+pkgId+"','"+uid+"','"+travel_date+"','"+adult+"','"+remark+"')";
			boolean r=dm.executeMyInsertUpdateOrDelete(command);
			msg=r==true?"Congratulation ! Your Package Booked Successfully,we will contact You Soon":"Sorry ! unable to Saved Booking";
		}catch(Exception e)
		{
			System.out.println("Error: "+e.getMessage());
		}
		ModelAndView mv=new ModelAndView();
		mv.setViewName("user/bookpackage");
		mv.addObject("res",msg);
			return mv;
		}
}