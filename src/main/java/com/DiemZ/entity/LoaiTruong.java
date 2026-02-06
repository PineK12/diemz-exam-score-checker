package com.DiemZ.entity;

import java.util.List;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

@Entity
@Table(name = "loaitruong")
public class LoaiTruong {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int maLoai;
	private String tenLoai;

	@OneToMany(mappedBy = "LTruong")
	private List<Truong> dsTruong_L;

	public int getMaLoai() {
		return maLoai;
	}

	public void setMaLoai(int maLoai) {
		this.maLoai = maLoai;
	}

	public String getTenLoai() {
		return tenLoai;
	}

	public void setTenLoai(String tenLoai) {
		this.tenLoai = tenLoai;
	}

	public List<Truong> getDsTruong() {
		return dsTruong_L;
	}

	public void setDsTruong(List<Truong> dsTruong) {
		this.dsTruong_L = dsTruong;
	}
}
