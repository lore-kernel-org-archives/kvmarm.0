Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220749;
	b=uaUeMbQ2oI4DAy8mCgbE03l1OnlSczjSW8Zn613Z6I4qTTBgyw2j5/EFbVr/yTl3ZbRH
	 lPmh0lPtnn58ZuCJn7kh/jSsaQPv8R5n9izoQQHFMa+36n93QiaZWtcVegr4JZ8HLcrSs
	 VOBjXLqX4jYY5bT3brmPrAE4SKbNFxOIsUSBZdI8xAc4tizE7M/sgDMzmFhh7CoC/Zoqx
	 /L0SJKEzlbei+hWeIulJyZ5eNxkIs1+YcPZGsggPdItCRwkkTpd5CBj0a3yRX//sQj5n7
	 fpKoHrmvDMMvS3Pxx0ViLRuo96lwRtwhNzBxKt12WUgrTEtPyrZ+yPk5u5qI6W1N1kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l6ZPeSCnfQuTlzP2D7gQrowkntu+peNHUpA5H8OVSHQ=;
	b=Iz/cT6R3sBEhPU8vKCUtT59mYrHlKm11oiHoNzp7yroCU2ujY4ZCfn4QAB1iXeY/OKUW
	 6UBsq4MN75GXRTn60Cboq5HVcKx75Y9YXsaAo74af/KME1vNBvlNhQZMA8HYv/fioQrPE
	 zfuIPjyfdZE6EzuHogADXH50ukzWSUrgtsbO99qDfmJusX3556Z5fEun7KuKKGCpEH6Hz
	 5m9Lmg5b+TMvLQGdYGcF6QoTwsceXwmITTHQ4SGVUkbdxXZwhVnoqhqx1/HMAdlAt31e2
	 deUSTSwq6ZEk0VkFogHzRW+9wgePFJWW18MrjCPE2ArgAFmHWQV4qzt6kBY8KPfqpbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ng6UNBVN;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7D4606A31A
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 14:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ng6UNBVN
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AMau7381819;
	Wed, 2 Dec 2026 14:12:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=l6ZPeS
	CnfQuTlzP2D7gQrowkntu+peNHUpA5H8OVSHQ=; b=Ng6UNBVNbu+PzLOActOCg0
	LhlEf2K8QoBN8OkX+Z9Rg7xF72ftS2OkOVrSjYaRwKQMcs5H7TouIQcXZPgOVa7q
	8rkYzj9kVJ+mxLlRlQOkG9eeolMumRkaGGCI+pAa15/xY+evhwr7z5ZUK+tMCNk1
	tSSimaNKHfa1RChPxgUnANk8yJEyQ1/Itw6+9fNeu0x/3KNxdxVA45xws4cup8y2
	4Bkk5QWcbLv+6VpFSkuoXB/K2QnGF2tLGjln4ZeLBzUaBhLLHWfHtZV5vK7KrHVU
	eJAXV9XWTPChdbZmv95GaZ1pA/yeSfUKFZTA8cCwb/0otS4h9NjxZmc6ED7vqxTA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf4276a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:08 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BXiMM2683022;
	Wed, 2 Dec 2026 14:12:08 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnndt2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:07 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EC46842860854
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:12:04 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 41D8D20040;
	Wed,  2 Dec 2026 14:12:04 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EC0DA20043;
	Wed,  2 Dec 2026 14:12:03 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:12:03 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:11:42 +0100
Subject: [PATCH 04/12] KVM: s390: arm64: Use register shadow helper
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
Message-Id: <20261202-smccc-v1-4-48340e2737b6@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX3B39/eiM7a+7
 gkmVXUqAfZ5kN3Ng2b8pn6kw/jlDGESsriG7b17hdiaQw8yzgLdKN8uLTwCdxgHFcbd41xSL7T4
 Izo97MqBaGx793dyiApItL9NgsSwHtA=
X-Proofpoint-ORIG-GUID: wKXgpa_tXXjvwAjTj0HqwU17qqUr9pWc
X-Proofpoint-GUID: wKXgpa_tXXjvwAjTj0HqwU17qqUr9pWc
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b102738 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=0FyHC-Wo9qrCbBAOYGoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX0AWR4E4FymKY
 Romr6g1U0IiNvj6sFrkl06TI6nJ63N/9BofNqSlLEWnIm1Nl48j0rze4OsGkUrkJ6TzUb9xqQde
 Xe5wjdI35a203UtApWD2W5Tk9VyT7u4n1vUGpCfmwzf6kvh/6RbudEWxAjWBGKyG7k7o9BPRX8/
 FF/qt/exJbrmk1QPfsPiEkcajQ++f63q8e2uIeaekGq0T5i7B40N93vQbU8e/VOfFAoyvPEEF+m
 btyoQ/DRzzBXcWXLQ1Q2y/pBPrR6aGdCvJMNHxhzxSH/1nQA8z+FrEv83PtPoJlSxa/Ei16mYZH
 aRT7ZfYjnFIxyyiOd87GsYVuBsr6rBJGx0cc1SDQGwBTL/I7dv8PvYFO0CKCzhA1ACjBWA1Gsbn
 nD/FE51eFbY2+T5sKTbuaTHK8uEh7h+/PX1lrRIbbsQeM7KBSbpOXPvFwtUdXOW6IJrqb66mp2k
 MRHpnA6fY27OJVoW1pQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

To clearly mark the intention of the save/restore around SAE and to give
a single point for the shadowing process add and use hepler functions to
save and restore the shadow copy of the shadowed registers. For EL 0/1
this process is symmetrical. For EL2 registers the registers only need
to be restored as the EL0/1 guest could not have modified those.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
 arch/s390/kvm/arm64/arm.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index cd59a382a70c..2ca2d7e18032 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -447,6 +447,21 @@ static noinstr void arm_vcpu_enter_exit(phys_addr_t sae_block)
 	guest_timing_exit_irqoff();
 }
 
+static void kvm_arm_restore_shadowed_regs(struct kvm_vcpu *vcpu)
+{
+	vcpu_write_host_sys_reg(vcpu, vcpu->arch.hcr_el2, SYS_HCR_EL2);
+	vcpu_write_host_sys_reg(vcpu, vcpu->arch.hcrx_el2, SYS_HCRX_EL2);
+	vcpu_write_host_sys_reg(vcpu, vcpu->arch.mpidr, SYS_VMPIDR_EL2);
+	_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.elr_el1, SYS_ELR_EL1);
+	_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.spsr_el1, SYS_SPSR_EL1);
+}
+
+static void kvm_arm_save_shadowed_regs(struct kvm_vcpu *vcpu)
+{
+	vcpu->arch.ctxt.elr_el1 = _vcpu_read_sys_reg(vcpu, SYS_ELR_EL1);
+	vcpu->arch.ctxt.spsr_el1 = _vcpu_read_sys_reg(vcpu, SYS_SPSR_EL1);
+}
+
 /** kvm_arch_vcpu_ioctl_run() - run arm64 vCPU
  *
  * Execute arm64 guest instructions using SAE.
@@ -516,16 +531,10 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		trace_kvm_entry(*vcpu_pc(vcpu));
 
 		kvm_adjust_pc(vcpu);
-		vcpu_write_host_sys_reg(vcpu, vcpu->arch.hcr_el2, SYS_HCR_EL2);
-		vcpu_write_host_sys_reg(vcpu, vcpu->arch.hcrx_el2, SYS_HCRX_EL2);
-		vcpu_write_host_sys_reg(vcpu, vcpu->arch.mpidr, SYS_VMPIDR_EL2);
-		_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.elr_el1, SYS_ELR_EL1);
-		_vcpu_write_sys_reg(vcpu, vcpu->arch.ctxt.spsr_el1, SYS_SPSR_EL1);
 
+		kvm_arm_restore_shadowed_regs(vcpu);
 		arm_vcpu_enter_exit(virt_to_phys(&vcpu->arch.sae_block));
-
-		vcpu->arch.ctxt.elr_el1 = _vcpu_read_sys_reg(vcpu, SYS_ELR_EL1);
-		vcpu->arch.ctxt.spsr_el1 = _vcpu_read_sys_reg(vcpu, SYS_SPSR_EL1);
+		kvm_arm_save_shadowed_regs(vcpu);
 
 		vcpu->mode = OUTSIDE_GUEST_MODE;
 		vcpu->stat.exits++;

-- 
2.56.1

