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
import RrrT.World_Yatra.modules.Mailer;

@Controller
public class AdminController 
{
	DBManager dm=new DBManager();
	String CommandText="";
	String msg="";
  @RequestMapping("/admin/dashboard")
  public ModelAndView open_dashboard(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
			  return new ModelAndView("redirect:/login");
	  return new ModelAndView("admin/dashboard");
  }
  @RequestMapping("/admin/managepackage")
  public ModelAndView open_managepackage(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  return new ModelAndView("admin/managepackage");
  }
  @RequestMapping("/admin/changepass")
  public ModelAndView open_changepass(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  return new ModelAndView("admin/changepass");
  }
  @RequestMapping("/admin/notification")
  public ModelAndView open_notification(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  return new ModelAndView("admin/notification");
  }
  @RequestMapping("/admin/managebookings")
  public ModelAndView open_managebookings(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	    String CommandText = "SELECT *from tbl_userbooking ORDER BY book_on DESC";
	      
	      ResultSet rs = dm.executeMySelect(CommandText);


	      ModelAndView mv = new ModelAndView();
	      mv.setViewName("admin/managebookings");
	      mv.addObject("result", rs);
	      return mv;
	 
  }

  @RequestMapping("admin/saveevent")
  public ModelAndView save_notification(@RequestParam String event_msg,HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  CommandText="insert into tbl_events(notification) values('"+event_msg+"')";
	  boolean res=dm.executeMyInsertUpdateOrDelete(CommandText);
	  msg=res==true?"Notification message saved successfully.":
		  "Sorry! unable to save notification.";
	  ModelAndView mv=new ModelAndView();
	  mv.setViewName("admin/notification");
	  mv.addObject("msg",msg);
	  
	  return mv;
  }
  @RequestMapping("admin/updatepass")
  public ModelAndView update_pass(@RequestParam String cur_pass,
		  @RequestParam String new_pass,@RequestParam String conf_pass,HttpSession ses)
  
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  if(new_pass.equals(conf_pass)==true)
	  {
	  String aid=ses.getAttribute("adminid").toString();
	  EncryptionManager em=new EncryptionManager();
	  String e_curpass=em.encryptMyData(cur_pass);
	  
	  CommandText="Select *from tbl_login where userid='"+aid+"' and pass='"+e_curpass+"'";
	  ResultSet rs=null;
	 try
	 {
		 //validation current pass
		 rs=dm.executeMySelect(CommandText);
		 if(rs.next()==true)
		 {
			 //updating password
			 String e_newpass=em.encryptMyData(new_pass);
			 CommandText="Update tbl_login set pass='"+e_newpass+"' where userid='"+aid+"'";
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
  mv.setViewName("admin/changepass"); //page name
  mv.addObject("msg",msg);
  return mv;
}
  @RequestMapping("/admin/manageenquiry")
  public ModelAndView open_manageenquiry(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  CommandText="Select *from tbl_enquiry order by enquiry_id desc";
	  ResultSet rs=dm.executeMySelect(CommandText);
	  ModelAndView mv=new ModelAndView();
	  mv.setViewName("admin/manageenquiry");
	  mv.addObject("result",rs);
	  return mv;
	
  }
  @RequestMapping("/admin/managefeed")
  public ModelAndView manage_feed(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  CommandText="Select f.fid,f.userid,f.title,f.feed_msg,f.fdt,r.name,r.pic_file_name from tbl_feedback f,tbl_registration r where f.userid=r.email order by f.fid desc";
	  ResultSet rs=dm.executeMySelect(CommandText);
	  ModelAndView mv=new ModelAndView();
	  mv.setViewName("admin/managefeed");
	  mv.addObject("result",rs);
	  return mv;
	
  }
  @RequestMapping("/admin/manageUser")
  public ModelAndView manage_user(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  CommandText="Select *from tbl_registration order by registration_dt desc";
	  ResultSet rs=dm.executeMySelect(CommandText);
	  ModelAndView mv=new ModelAndView();
	  mv.setViewName("admin/manageUser");
	  mv.addObject("result",rs);
	  return mv;
  }
  @RequestMapping("/admin/send")
  public ModelAndView open_send(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  return new ModelAndView("admin/send");
  }
  @RequestMapping(value = "/admin/submitsend", method = RequestMethod.POST)
  public ModelAndView submit_send(@RequestParam String sendto,@RequestParam String subject,@RequestParam String message,HttpSession ses ) 
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  Mailer m=new Mailer();
	  boolean r=m.sendEmail(sendto, subject, message);
	  String msg=r==true?"Email Sent successfully.":"Sorry! unable to sent email.";
	  ModelAndView mv=new ModelAndView();
	  mv.setViewName("admin/send");
	  mv.addObject("msg",msg);
	  return mv;
     
  }
//Package Management by Admin
  @RequestMapping(value="admin/savePackage",method=RequestMethod.POST)
	public ModelAndView save_pkg(@RequestParam String pkg_id,
			@RequestParam String pkg_loc,
			
			@RequestParam String pkg_rate,
			@RequestParam String pkg_desc,
			@RequestParam String pkg_duration,
			@RequestParam CommonsMultipartFile pkg_pic,HttpSession ses)
	{
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
		String result="";
		try
		{
			//save file
			long fsize=pkg_pic.getSize();
			if(fsize>0)
			{
				String file_name=pkg_pic.getOriginalFilename();
				String ext=file_name.substring(file_name.lastIndexOf('.')).toUpperCase();
				if(ext.equals(".PNG") || ext.equals(".JPG") || ext.equals(".JPEG") ||ext.equals(".AVIF"))
				{
					String fpath=ses.getServletContext().getRealPath("/resources/pkg_pics");
					FileOutputStream fos=new FileOutputStream(fpath+"/"+file_name);
					byte []fbyte=pkg_pic.getBytes();
					fos.write(fbyte);
					fos.close();
					//db code 

					String Command="insert into tbl_Addpkg(pkg_id,destination,pkg_rate,duration,pkg_desc,pkg_photo) values('"+pkg_id+"','"+pkg_loc+"','"+pkg_rate+
							"','"+pkg_duration+"','"+pkg_desc+"','"+file_name+"')";
					DBManager dm=new DBManager();
					boolean b=dm.executeMyInsertUpdateOrDelete(Command);
					result=b==true?"Congratulation New Package Added Successfully !":
						"Sorry! unable to Add Package";
					
				}
				else
				{
					result="Invalid file type.please choose in PNG,JPG,JPEG,AVIF";
				}
			}
			else
			{
				result="please choose a picture/file";
			}
			
		}
		catch (Exception e) {
			System.out.println("Error: "+e.getMessage());
			result="Sorry! unable to Add Package.This is internal problem";
		}
		ModelAndView mv=new ModelAndView();
		mv.setViewName("admin/managepackage");
		mv.addObject("msg",result);
		return mv;
	}
//Manage User Complain....
  @RequestMapping("admin/managecomplaint")
  public ModelAndView manage_complaint(HttpSession ses) {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
      String CommandText = "SELECT c.cid, c.userid, c.subject, c.complain_msg, c.cdt, r.name, r.pic_file_name FROM tbl_complain c, tbl_registration r WHERE c.userid = r.email ORDER BY c.cid DESC";
      
      ResultSet rs = dm.executeMySelect(CommandText);


      ModelAndView mv = new ModelAndView();
      mv.setViewName("admin/managecomplaint");
      mv.addObject("result", rs);
      return mv;
  }
  //for logout
  @RequestMapping("/admin/logout")
  public ModelAndView logout(HttpSession ses)
  {
	  if(ses.getAttribute("adminid")==null)
		  return new ModelAndView("redirect:/login");
	  ses.removeAttribute("adminid");
	  ses.invalidate();
	  return new ModelAndView("redirect:/login"); //url of login page in homecontroller
  }


}
