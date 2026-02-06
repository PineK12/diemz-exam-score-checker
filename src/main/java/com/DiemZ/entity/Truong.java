package com.DiemZ.entity;

import java.util.List;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Table;

@Entity
@Table(name = "truong")
public class Truong {
	@Id
	private String maTruong;
	private String tenTruong;
	private String diaChi;
	private String sdt;
	private String email;
	private String facebook;
	private String website;

	@ManyToOne
	@JoinColumn(name = "maLoai")
	private LoaiTruong LTruong;

	@ManyToOne
	@JoinColumn(name = "maSoHuu")
	private LoaiSoHuu LSoHuu;

	@OneToMany(mappedBy = "truong")
	private List<DiemChuan> dsDiem;

	public List<DiemChuan> getDsDiem() {
		return dsDiem;
	}

	public void setDsDiem(List<DiemChuan> dsDiem) {
		this.dsDiem = dsDiem;
	}

	public String getMaTruong() {
		return maTruong;
	}

	public void setMaTruong(String maTruong) {
		this.maTruong = maTruong;
	}

	public String getTenTruong() {
		return tenTruong;
	}

	public void setTenTruong(String tenTruong) {
		this.tenTruong = tenTruong;
	}

	public String getDiaChi() {
		return diaChi;
	}

	public void setDiaChi(String diaChi) {
		this.diaChi = diaChi;
	}

	public String getSdt() {
		return sdt;
	}

	public void setSdt(String sdt) {
		this.sdt = sdt;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getFacebook() {
		return facebook;
	}

	public void setFacebook(String facebook) {
		this.facebook = facebook;
	}

	public String getWebsite() {
		return website;
	}

	public void setWebsite(String website) {
		this.website = website;
	}

	public LoaiTruong getLTruong() {
		return LTruong;
	}

	public void setLTruong(LoaiTruong lTruong) {
		LTruong = lTruong;
	}

	public LoaiSoHuu getLSoHuu() {
		return LSoHuu;
	}

	public void setLSoHuu(LoaiSoHuu lSoHuu) {
		LSoHuu = lSoHuu;
	}
}
