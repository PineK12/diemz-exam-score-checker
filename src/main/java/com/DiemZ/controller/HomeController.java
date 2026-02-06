package com.DiemZ.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.DiemZ.entity.DiemChuan;
import com.DiemZ.entity.Truong;
import com.DiemZ.service.DiemChuanSERVICE;
import com.DiemZ.service.TruongSERVICE;

@Controller
public class HomeController {

	@Autowired
	private TruongSERVICE truongSERVICE;
	@Autowired
	private DiemChuanSERVICE diemChuanSERVICE;

	// Trang chu
	@RequestMapping("/home")
	public String homePage(Model m) {

		// lay tt 3 Truong tu chon
		Truong TDN, LHP, LMX;
		TDN = truongSERVICE.getTruong_Ma("THPT_110");
		LMX = truongSERVICE.getTruong_Ma("THPT_106");
		LHP = truongSERVICE.getTruong_Ma("THPT_111");
		m.addAttribute("TDN", TDN);
		m.addAttribute("LMX", LMX);
		m.addAttribute("LHP", LHP);

		return "home";
	}

	// Trang ds All Truong va ds tim kiem Truong
	@GetMapping("/schools")
	public String shoolsPage(@RequestParam(name = "page", defaultValue = "0") int page,
			@RequestParam(defaultValue = "10") int size, @RequestParam(name = "search", required = false) String search,
			@RequestParam(name = "location", required = false) String location,
			@RequestParam(name = "own", required = false) String own,
			@RequestParam(name = "type", required = false) String type, Model model) {

		boolean filter = false;
		if ((location != null && !location.isEmpty()) || (type != null && !type.isEmpty())
				|| (own != null && !own.isEmpty())) {
			filter = true;
		}

		List<Truong> truongs;
		long totalItems;

		if (filter == true) {
			truongs = truongSERVICE.getTruongsFilter(location, own, type, page, size);
			totalItems = truongSERVICE.countTruongsFilter(location, own, type);

			System.out.print("Tong: " + totalItems);
		} else {
			truongs = truongSERVICE.getTruongsPaging(search, page, size);
			totalItems = truongSERVICE.countTruongs(search);
		}

		int totalPages = (int) Math.ceil((double) totalItems / size);

		model.addAttribute("dsTruong", truongs);
		model.addAttribute("currentPage", page);
		model.addAttribute("totalPages", totalPages);
		model.addAttribute("location", location);
		model.addAttribute("type", type);
		model.addAttribute("own", own);
		model.addAttribute("search", search);
		return "schools";
	}

	// Trang Thong bao
	@RequestMapping("/notifications")
	public String notificationsPage() {
		return "notifications";
	}

	// Trang Lien he
	@RequestMapping("/contact")
	public String contactPage() {
		return "contact";
	}

	// Trang Chi tiet Truong
	@RequestMapping("/school-details")
	public String schoolDetailsPage(@RequestParam("id") String maTruong, Model m) {

		// lay Truong qua ID duoc gui qua
		Truong trg = truongSERVICE.getTruong_Ma(maTruong);
		m.addAttribute("truong", trg);

		// lay Diem Chuan
		List<DiemChuan> diems = diemChuanSERVICE.getDiem(maTruong);
		m.addAttribute("diems", diems);
		return "school-details";
	}
}
