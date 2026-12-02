Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220751;
	b=lveAdXsODtOCCq5sJcD+sutKgeU3K36BjQ8m//f3AjQT/yA9W32/EJ/gze06NYItk8zz
	 HeUSqmogV3+eTh4qfrslcN6gNKduRRAKfbey5fx2dcwdfFOnxiVK+D0sCLm4SLgPQPjQN
	 ZjTD/z4vEj/KziWcRqmvLacbVwVE8N7OP5xPoMI5oFDV2+T3U0aiJUugDb1dYqLCdqZtB
	 34ZdveaR2+VIxbUd98GUBo8uvJXL3zBLiME0vKDmU5dmAtnRDdCxx5lhaHXV5ln1D8n6j
	 wpxM3FFEvUsTH+aWtqbRJfyfKsEzZclH44PwfHJ5dnMYKWc26XogbEdtGHEfYeuwiVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OTg60P+D2JESbwxLpLZp6lUhmI1IZFMmqglWJuqc0UI=;
	b=kbm1sVSzVsDT4p1Nnx5zobt7gkRGZis7EbMemUm46gSU6o+RxEqQm99W1fKhFQMWZ+9f
	 CgV2BVdOdz4AP8FtUYlONGTeOLnt4HK2mhxM4xhsDXTWoRwUedZyAKS2QbRnSUUBAs5Gq
	 kzfta8kTUMEvc7RlxZMj30oXZKK/V4hQ+/CY2Xn45vfOgMjsuYHCDHMpfU2iOtkdd2krX
	 dKtJ35P8CVwHNzvjgK165hYH0V0TNaMYksjU2MNPYR29df4B/rfn6okjEJT1NRDKcdKTH
	 DniJmFdZaRwHp5FFY2vjPdEhpi3bINV01D6QlnwsOmY5p+L69jwdknibK3SDe5jtKlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r0eeg6cz;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BD0606A32C
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 14:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BD0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r0eeg6cz
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM6gN233329;
	Wed, 2 Dec 2026 14:12:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=OTg60P
	+D2JESbwxLpLZp6lUhmI1IZFMmqglWJuqc0UI=; b=r0eeg6czvWqfSFe8jzut1H
	KkuZFUFtSVNUEEZ5Qw9HXT3xNmODo4XZKfmt+rdRbxhfB3PVRvuXOxxT8zmxVzCL
	otxpB3cVyb9FXNBtfuaPD1Ln0Jj0eXYbwsb9QRaUaMhAe2sYM/pNBhz42u/1FnLP
	yVO2dkzdTt2SKFskAQSRuz22T71a3bjDTqgESLjz6bDA6w3hjiter817WZA+DXlv
	93aDlzMwVvQ8qLNeyOn12Mc2W7RBVjvGbgpIRwX5K5iFzT2Qng9hbmHs0eb6906h
	qJVLFlz42I0MGcnBG3CDqkZjujPK7skBoaDgQuOSmlNnKpflCjGslc+OuYNH0XsA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku9x9x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:09 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BXDFv3858151;
	Wed, 2 Dec 2026 14:12:08 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv3rwj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:08 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EC4tv42860856
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:12:04 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8EF7B20040;
	Wed,  2 Dec 2026 14:12:04 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4572F2004B;
	Wed,  2 Dec 2026 14:12:04 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:12:04 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:11:43 +0100
Subject: [PATCH 05/12] KVM: s390: arm64: Shadow the guest timer CVAL
 registers
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-smccc-v1-5-48340e2737b6@linux.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
In-Reply-To: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, Steffen Eiden <seiden@linux.ibm.com>
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b102739 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=rHhbmdNvPfzbTZ1wL8AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXy8Svbz79aCPq
 TyTmmdCmF52da+tMTCY1v97SEniD6XynbKQ2jMTRUxGDMY4QiomH0XqMeU0dj0/Ecfub77jmOb9
 qb2asyQxWcOWh2G2aQfsC37OoNSw+C8zv6HCIf0E3Qk517yvygNja1Tet8I5Wm1fuYS7nj86h9h
 cVlR95pM35wvodsQFSPy/yH7CsrgrVibcfaTg1Wyjjt3dPqJvdtl3W3KBj/HPkhXuuLOdky1BAr
 fJWlHtwpjJISOAGH8TC+0UFHf4i7aaVZfiCo6z1N2Vz8ypMzh4JHXsOqhGNyMucl8Ro6UeyYnhy
 i58VSN1+MFmtAe+hBqnZJnXFwz3RUPhkblgpICbWzsY2BOAFqB1iUCLZvbyWqtNIbc5eINYhsRA
 baXixhAj/KxP5pwgmMiR/Ezi088avk6fVb33jVPnSEOBxrrxwDFruvVyCdEXypv0pL3VwAglZBA
 m7w5sAT5isEsTHS+8Gg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXzBh2/sajyt7t
 AtU6dwo3BWiSG6FbPDacVXcltHfq6p14naP/S+neTHk9QvKUl58qK6FhIdqrQ2ylOQE7+vDkIqp
 o9uzoGN+HE5M32DVw3nAu0bOr/cTscw=
X-Proofpoint-ORIG-GUID: GLvvxJUim4ZPe23FYMn1aaDaMPFl0B08
X-Proofpoint-GUID: GLvvxJUim4ZPe23FYMn1aaDaMPFl0B08
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

The timer registers {CNTP,CNTV}_CVAL_EL0 so far live solely in the save
area and are only accessible through EASR/SASR, which is valid only from
the vCPU thread while it owns the guest state. The accessors assert that
a loaded vCPU is the currently running one, and an EASR read issued from
any other CPU returns that CPU's registers instead of the guest's.

The timer emulation added later in this series reads CVAL from a hard
hrtimer callback that can fire on any CPU, concurrently with the vCPU
being loaded or put elsewhere. Give both registers plain memory shadows
in struct kvm_cpu_context so that guest timer state is readable from any
context.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
 arch/s390/include/asm/kvm_host_arm64.h | 8 ++++++--
 arch/s390/kvm/arm64/arm.c              | 4 ++++
 arch/s390/kvm/arm64/sys_regs.c         | 8 ++++----
 3 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/arch/s390/include/asm/kvm_host_arm64.h b/arch/s390/include/asm/kvm_host_arm64.h
index a76e1bfc64bb..3d9284e1c511 100644
--- a/arch/s390/include/asm/kvm_host_arm64.h
+++ b/arch/s390/include/asm/kvm_host_arm64.h
@@ -68,6 +68,10 @@ struct kvm_cpu_context {
 	/* shadowed sysregs to comply with arm64 infrastructure */
 	u64 elr_el1;
 	u64 spsr_el1;
+
+	/* shadowed timer sysregs */
+	u64 cntp_cval_el0;
+	u64 cntv_cval_el0;
 };
 
 struct kvm_vcpu_arch {
@@ -329,6 +333,8 @@ enum vcpu_sysreg {
 	MPIDR_EL1,
 	ELR_EL1,
 	SPSR_EL1,
+	CNTP_CVAL_EL0,
+	CNTV_CVAL_EL0,
 	),
 
 	/* EL 0,1 register from save area in order of appearance */
@@ -337,8 +343,6 @@ enum vcpu_sysreg {
 	AFSR0_EL1,
 	AFSR1_EL1,
 	CNTFRQ_EL0,
-	CNTP_CVAL_EL0,
-	CNTV_CVAL_EL0,
 	DISR_EL1,
 	MIDR_EL1,
 	OSLSR_EL1,
diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index 2ca2d7e18032..61f0078e82d1 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -454,12 +454,16 @@ static void kvm_arm_restore_shadowed_regs(struct kvm_vcpu *vcpu)
 	vcpu_write_host_sys_reg(vcpu, vcpu->arch.mpidr, SYS_VMPIDR_EL2);
 	_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.elr_el1, SYS_ELR_EL1);
 	_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.spsr_el1, SYS_SPSR_EL1);
+	_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.cntp_cval_el0, SYS_CNTP_CVAL_EL0);
+	_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.cntv_cval_el0, SYS_CNTV_CVAL_EL0);
 }
 
 static void kvm_arm_save_shadowed_regs(struct kvm_vcpu *vcpu)
 {
 	vcpu->arch.ctxt.elr_el1 = _vcpu_read_sys_reg(vcpu, SYS_ELR_EL1);
 	vcpu->arch.ctxt.spsr_el1 = _vcpu_read_sys_reg(vcpu, SYS_SPSR_EL1);
+	vcpu->arch.ctxt.cntp_cval_el0 = _vcpu_read_sys_reg(vcpu, SYS_CNTP_CVAL_EL0);
+	vcpu->arch.ctxt.cntv_cval_el0 = _vcpu_read_sys_reg(vcpu, SYS_CNTV_CVAL_EL0);
 }
 
 /** kvm_arch_vcpu_ioctl_run() - run arm64 vCPU
diff --git a/arch/s390/kvm/arm64/sys_regs.c b/arch/s390/kvm/arm64/sys_regs.c
index 50979e29fec4..11a60a74f90f 100644
--- a/arch/s390/kvm/arm64/sys_regs.c
+++ b/arch/s390/kvm/arm64/sys_regs.c
@@ -77,6 +77,8 @@ static __always_inline u64 read_special_sr(const struct kvm_vcpu *vcpu,
 	case CNTV_CTL_EL0:	return vcpu->arch.sae_block.cntv_ctl;
 	case CONTEXTIDR_EL1:	return vcpu->arch.sae_block.contextidr_el1;
 	case SP_EL1:		return vcpu->arch.sae_block.sp_el1;
+	case CNTP_CVAL_EL0:	return vcpu->arch.ctxt.cntp_cval_el0;
+	case CNTV_CVAL_EL0:	return vcpu->arch.ctxt.cntv_cval_el0;
 	default:
 		WARN(true, "%s wants to read non-special register %x", __func__, reg);
 		return SR_INVALID;
@@ -91,8 +93,6 @@ static __always_inline u64 read_sr_from_vcpu(const struct kvm_vcpu *vcpu,
 	case AFSR0_EL1:		return _vcpu_read_sys_reg(vcpu, SYS_AFSR0_EL1);
 	case AFSR1_EL1:		return _vcpu_read_sys_reg(vcpu, SYS_AFSR1_EL1);
 	case CNTFRQ_EL0:	return _vcpu_read_sys_reg(vcpu, SYS_CNTFRQ_EL0);
-	case CNTP_CVAL_EL0:	return _vcpu_read_sys_reg(vcpu, SYS_CNTP_CVAL_EL0);
-	case CNTV_CVAL_EL0:	return _vcpu_read_sys_reg(vcpu, SYS_CNTV_CVAL_EL0);
 	case DISR_EL1:		return _vcpu_read_sys_reg(vcpu, SYS_DISR_EL1);
 	case MIDR_EL1:		return _vcpu_read_sys_reg(vcpu, SYS_MIDR_EL1);
 	case OSLSR_EL1:		return _vcpu_read_sys_reg(vcpu, SYS_OSLSR_EL1);
@@ -160,6 +160,8 @@ static __always_inline void write_special_sr(struct kvm_vcpu *vcpu, u64 val,
 	case SP_EL1:		vcpu->arch.sae_block.sp_el1 = val;		break;
 	case ELR_EL1:		vcpu->arch.ctxt.elr_el1 = val;			break;
 	case SPSR_EL1:		vcpu->arch.ctxt.spsr_el1 = val;			break;
+	case CNTP_CVAL_EL0:	vcpu->arch.ctxt.cntp_cval_el0 = val;		break;
+	case CNTV_CVAL_EL0:	vcpu->arch.ctxt.cntv_cval_el0 = val;		break;
 	default:
 		WARN(true, "%s wants to write non-special register %x", __func__, reg);
 	}
@@ -173,8 +175,6 @@ static __always_inline void write_sr_to_vcpu(struct kvm_vcpu *vcpu, u64 val,
 	case AFSR0_EL1:		_vcpu_write_sys_reg(vcpu, val, SYS_AFSR0_EL1);		break;
 	case AFSR1_EL1:		_vcpu_write_sys_reg(vcpu, val, SYS_AFSR1_EL1);		break;
 	case CNTFRQ_EL0:	_vcpu_write_sys_reg(vcpu, val, SYS_CNTFRQ_EL0);		break;
-	case CNTP_CVAL_EL0:	_vcpu_write_sys_reg(vcpu, val, SYS_CNTP_CVAL_EL0);	break;
-	case CNTV_CVAL_EL0:	_vcpu_write_sys_reg(vcpu, val, SYS_CNTV_CVAL_EL0);	break;
 	case DISR_EL1:		_vcpu_write_sys_reg(vcpu, val, SYS_DISR_EL1);		break;
 	case MIDR_EL1:		_vcpu_write_sys_reg(vcpu, val, SYS_MIDR_EL1);		break;
 	case PAR_EL1:		_vcpu_write_sys_reg(vcpu, val, SYS_PAR_EL1);		break;

-- 
2.56.1

