package com.DiemZ.entity;

import java.util.List;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

@Entity
@Table(name = "loaisohuu")
public class LoaiSoHuu {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int maSoHuu;
	private String tenSoHuu;

	@OneToMany(mappedBy = "LSoHuu")
	private List<Truong> dsTruong_SH;

	public int getMaSoHuu() {
		return maSoHuu;
	}

	public void setMaSoHuu(int maSoHuu) {
		this.maSoHuu = maSoHuu;
	}

	public String getTenSoHuu() {
		return tenSoHuu;
	}

	public void setTenSoHuu(String tenSoHuu) {
		this.tenSoHuu = tenSoHuu;
	}

	public List<Truong> getDsTruong_SH() {
		return dsTruong_SH;
	}

	public void setDsTruong_SH(List<Truong> dsTruong_SH) {
		this.dsTruong_SH = dsTruong_SH;
	}
}
