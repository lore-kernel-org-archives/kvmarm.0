Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220768;
	b=3M1wIdwqhoVYSsOhEoH5giSIuZgztsqVx75slwKSD72q5oYSj/PnXLsxzP76NKtzb+aw
	 ibYjoG69lDuybbVUCYS/z6ncuv1rhaz666nf2MxpJDY73/86KfI3F8+DeRSSi3WqzD4Ul
	 TudJdFPMUlHUo6N9C720yXYlhOSt/26bJJPatDsPK5xtt7f5cKDgmZ/ofWtnL5qrD2JYD
	 zKEQHJ8k4d2o6wmFiXZeDv76KhLD0W0EcojNXWX08QjYnvfQ7OSeYNoqKnYliluZ4sODA
	 eAfESOuMlwAR8lHMpg78DJ7Anpg2n19fFwh17MLws58qaj+aUIAQBLajDlNWjNLS5NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J8Q0G/xqTz80OmbvpmRo1s4zX6dxUhlHw35N4sL5eYA=;
	b=z3+/GnpZmrZT3yY5sfys3BDXExkuGzqG+0XZpaG3ft1neLQ8RanrrGGkif/cV/z3uxM3
	 vH1rNugS7zwyhGtwLMmTkuKO0wrSeGv+Uabk92IfpnxQfc0DT5F0cqRt5B6Lp83bFkX40
	 OglPCOrkfjr7jvjXHyprJ9xRsfIlBY2ZFyMnObbAcIu6RrR4QzHlqKpcYxUY+oZo54jKt
	 b0ZtwbTrLtcyb+Tn4WFJtxSsP3YOQncQ7ZA7g9gwgplk4N9eE4wJLJrOyTSbusoW5YZga
	 0+AOlZb4xoDONDgnOYenMhL4DwZhNj0eRB5y8J/saFXi4nOe9ihktdkohRG7zM1OCxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TvHMTQJa;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB1F606A6A3
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 14:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB1F606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TvHMTQJa
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AMHm5198098;
	Wed, 2 Dec 2026 14:12:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=J8Q0G/
	xqTz80OmbvpmRo1s4zX6dxUhlHw35N4sL5eYA=; b=TvHMTQJacAujitiRIOpr7z
	uOrvFQIC5tLU30lViA7ACWu4ZXM+3RXtHDij9UdqcHVdPI6+MYY5bMm2gmDCclw6
	pkQHMJWQvYRJNh6HVWVKQZiuwXd0LWt1PlZct/E+i7+vcG1170O1/fYeXGuyzS/6
	gkTBf6et6fz3XYFdhRAuvzfnRdn424TS+T41+7/LqQN8KJ0ukL64HOoYnMZt3KBg
	PyH8dm7bH2B/P+vCZ22hTtk1MAIiMf7/Hw7UJfLvBLF+4GQgF7JfvLTh1zya7slS
	ld6K7cmEUq4zyJxfCxs5pL9UiuCES1Ipy3F1LwCuYtScgaCmBsw6ow5m3wJteQmw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckj9js-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:08 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BZfag1626953;
	Wed, 2 Dec 2026 14:12:07 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq4a1y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:07 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EC3Gk6684992
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:12:03 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8FF4320040;
	Wed,  2 Dec 2026 14:12:03 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 422E220043;
	Wed,  2 Dec 2026 14:12:03 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:12:03 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:11:40 +0100
Subject: [PATCH 02/12] arm64: Share timer and smccc functionality with s390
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
Message-Id: <20261202-smccc-v1-2-48340e2737b6@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX4wXJQts9u3j4
 do3yGa+KwMC7kBUQ5CU6sXjUwvUjo0nDZ/nKPok6SMKUhDoOf/JcP2lHjm4FlE608BleohUmGiA
 1dLMHWS1rbGPEkvi9euiETT7qxPYZrE=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b102738 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=r-xEq-E5ctG86EsfqpQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX5Dm7tH3nq29F
 3S9JCRXXz4StDYcQpw3eDhW3k3nPjFG7rxA9KcAN9rXcRlHAseUwBnJ3P/qiTlBdBN1MqDSEMId
 0DZ56y8sBPPogUZ7ib7feIBuJE3m1OvyGlV+Y7rNHFveOcfaAJPRGPEFjDbX4vi0PYafOKf8BFe
 eeqiPJXDjjdjVzhkvp9XFJg8dnNL6r5G5NBipuNiIvr8CX69or7FCxpeVBtpilkmdmqnsvxV26j
 pUeSpV2i9fgSQnBdL40a3w7j/Q5qtLgYo57NDTNHnrXxiCXXWG/krmOhhSWbAZTKduwHsxd4AT8
 d6th+CRoO2mX3cnUxjo1Y99oezSEafyh57N3W0ce1M8BlSuirC1dqQIhIPm6fxu+pSCvIygOevL
 4wghK1xBLJe1Wc/0f2nHspXPvBrZ7fnHXwH59zUHZ5cdCq6sY3ahXGmae7NPP/B/tX2FIFAvrUQ
 aTMHXGCvmRUS1Y/LwCg==
X-Proofpoint-GUID: k8p5ok83MCBgbmzJS-7E4UxfE7pYyJJH
X-Proofpoint-ORIG-GUID: k8p5ok83MCBgbmzJS-7E4UxfE7pYyJJH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

Share functions and definitions required to implement guest timers and
smccc.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
 arch/arm64/include/asm/kvm_emulate.h |  4 ++--
 arch/arm64/include/asm/kvm_host.h    | 36 ++++++++++++++++++++----------------
 arch/arm64/include/asm/kvm_mmu.h     |  2 ++
 arch/arm64/include/asm/pvclock-abi.h |  1 +
 4 files changed, 25 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 9e75db26929c..71e4024825eb 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -546,13 +546,13 @@ static inline bool kvm_is_write_fault(struct kvm_vcpu *vcpu)
 	return esr_abt_is_write_fault(kvm_vcpu_get_esr(vcpu));
 }
 
-#endif /* ARM64_S390_COMMON == 1 */
-
 static inline unsigned long kvm_vcpu_get_mpidr_aff(struct kvm_vcpu *vcpu)
 {
 	return __vcpu_sys_reg(vcpu, MPIDR_EL1) & MPIDR_HWID_BITMASK;
 }
 
+#endif /* ARM64_S390_COMMON == 1 */
+
 /* In nVHE hyp code, registers are always in memory: use the raw accessors. */
 #if defined(__KVM_NVHE_HYPERVISOR__)
 #define vcpu_read_sys_reg(v, r)		__vcpu_sys_reg(v, r)
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 5072de2ac8ce..4ed8c2bd2101 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -124,6 +124,20 @@ struct kvm_vm_id_regs {
 	u64 ctr_el0;
 };
 
+/**
+ * struct kvm_smccc_features: Descriptor of the hypercall services exposed to the guests
+ *
+ * @std_bmap: Bitmap of standard secure service calls
+ * @std_hyp_bmap: Bitmap of standard hypervisor service calls
+ * @vendor_hyp_bmap: Bitmap of vendor specific hypervisor service calls
+ */
+struct kvm_smccc_features {
+	unsigned long std_bmap;
+	unsigned long std_hyp_bmap;
+	unsigned long vendor_hyp_bmap; /* Function numbers 0-63 */
+	unsigned long vendor_hyp_bmap_2; /* Function numbers 64-127 */
+};
+
 #endif /* ARM64_S390_COMMON == 1 */
 
 #define KVM_DIRTY_LOG_MANUAL_CAPS   (KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE | \
@@ -354,20 +368,6 @@ struct kvm_s2_mmu {
 struct kvm_arch_memory_slot {
 };
 
-/**
- * struct kvm_smccc_features: Descriptor of the hypercall services exposed to the guests
- *
- * @std_bmap: Bitmap of standard secure service calls
- * @std_hyp_bmap: Bitmap of standard hypervisor service calls
- * @vendor_hyp_bmap: Bitmap of vendor specific hypervisor service calls
- */
-struct kvm_smccc_features {
-	unsigned long std_bmap;
-	unsigned long std_hyp_bmap;
-	unsigned long vendor_hyp_bmap; /* Function numbers 0-63 */
-	unsigned long vendor_hyp_bmap_2; /* Function numbers 64-127 */
-};
-
 struct kvm_protected_vm {
 	pkvm_handle_t handle;
 	struct kvm_hyp_memcache stage2_teardown_mc;
@@ -381,6 +381,8 @@ struct kvm_protected_vm {
 	bool is_dying;
 };
 
+#if ARM64_S390_COMMON == 1
+
 struct kvm_mpidr_data {
 	u64			mpidr_mask;
 	DECLARE_FLEX_ARRAY(u16, cmpidr_to_idx);
@@ -398,6 +400,8 @@ static inline u16 kvm_mpidr_index(struct kvm_mpidr_data *data, u64 mpidr)
 
 struct kvm_vcpu *kvm_mpidr_to_vcpu(struct kvm *kvm, unsigned long mpidr);
 
+#endif /* ARM64_S390_COMMON == 1 */
+
 struct kvm_sysreg_masks;
 
 enum fgt_group_id {
@@ -1406,8 +1410,6 @@ unsigned long kvm_mmio_read_buf(const void *buf, unsigned int len);
 int kvm_handle_mmio_return(struct kvm_vcpu *vcpu);
 int io_mem_abort(struct kvm_vcpu *vcpu, phys_addr_t fault_ipa);
 
-#endif /* ARM64_S390_COMMON == 1 */
-
 /*
  * Returns true if a Performance Monitoring Interrupt (PMI), a.k.a. perf event,
  * arrived in guest context.  For arm64, any event that arrives while a vCPU is
@@ -1430,6 +1432,8 @@ int kvm_arm_pvtime_get_attr(struct kvm_vcpu *vcpu,
 int kvm_arm_pvtime_has_attr(struct kvm_vcpu *vcpu,
 			    struct kvm_device_attr *attr);
 
+#endif /* ARM64_S390_COMMON == 1 */
+
 extern unsigned int __ro_after_init kvm_arm_vmid_bits;
 int __init kvm_arm_vmid_alloc_init(void);
 void __init kvm_arm_vmid_alloc_free(void);
diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 32392abf2e21..7f11b7d76c82 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -297,6 +297,7 @@ static inline int kvm_read_guest_lock(struct kvm *kvm,
 	return ret;
 }
 
+#if ARM64_S390_COMMON == 1
 static inline int kvm_write_guest_lock(struct kvm *kvm, gpa_t gpa,
 				       const void *data, unsigned long len)
 {
@@ -307,6 +308,7 @@ static inline int kvm_write_guest_lock(struct kvm *kvm, gpa_t gpa,
 
 	return ret;
 }
+#endif /* ARM64_S390_COMMON == 1 */
 
 #define kvm_phys_to_vttbr(addr)		phys_to_ttbr(addr)
 
diff --git a/arch/arm64/include/asm/pvclock-abi.h b/arch/arm64/include/asm/pvclock-abi.h
index c4f1c0a0789c..0e38e38fc804 100644
--- a/arch/arm64/include/asm/pvclock-abi.h
+++ b/arch/arm64/include/asm/pvclock-abi.h
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /* Copyright (C) 2019 Arm Ltd. */
+/* Whole file is shared with s390 */
 
 #ifndef __ASM_PVCLOCK_ABI_H
 #define __ASM_PVCLOCK_ABI_H

-- 
2.56.1

