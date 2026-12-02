Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220766;
	b=UevNed6YF8k08nb4UMxlowGqg7UOcVUvj7g3K2JzoF0aM+K2cFFrtTgN6eUDSPHYI3E9
	 lCvCmy988eHqT+H06awNDH5odBOLUtoj0Rmlnz0teZuL7CueW6ZYm4Mamus2pDtBROyiN
	 0MLjssbF5qbtz6tcnUEHc17KsKipF7W577cvAjl+SfODYzMPX7DAJ62Yh5NDe19ZfBqmm
	 k9mIylMcFpzdKPKJRoTz77PT3giqu9hAAZd5+jbTuFy4LO/MxwFlOQwaQRaSfGeBNKvAU
	 ceqOg0Cw0j1kShk3ke0O45X/w/3DAk/0MgtqjUUygzSUPL4Yn5aLyjNhvmCfC3vg9rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+tUmEmYlfmeT0sEHspt5R1hnaGGW8BZJNsKalKzJvjI=;
	b=RNnq1gWz//c4A0ZxjCTA9DGUaAx4jRsM6M9gfWT6zHI0F37vArC7X4IpHVo/M9YRznqD
	 8w50LH8FT5Bh12oS8YUDMNfNoLPx/ZfHZyWYpvH32/SXTWPGdEcPprgBf5fTYLyCrCfTL
	 1Rzax+pvJwsJmejSLPpj+1WsICex5x/qLuaXh5sJ6oq3NY7BDFT31ZWw2+iP1rVZNKxn8
	 7JDPm0flsx9BvrzdUOozJKqCKSVAMfh7Rk8GwlfRY+lGajAr2W4fKsIsvjWUiEGaZw5fX
	 Y+4Umc+NOQWFbS566t+3uwEV2NU4LBhSvGu+CjSVoDkdeZ2BwJUZplo4Y+Y0rJDDM5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OoEaYu2N;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9C3606A334
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 14:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9C3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OoEaYu2N
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AMZ0v234691;
	Wed, 2 Dec 2026 14:12:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+tUmEm
	YlfmeT0sEHspt5R1hnaGGW8BZJNsKalKzJvjI=; b=OoEaYu2N3ZYCkvjC2UQ5FS
	YUISRLpAuBhGUHJnZowv2LFVGRldVtemeulHfrIVY5yNdSZNZrTwccMt9I1CMvzl
	sI3xHdLrFab+9HvCDxNff1cRe0ToJr/nCqppHIwyLOjoWfHAAmGLzviBykneR1Ko
	5Zp8KHjW3F/iI/k5TwBwT5CfMJ9XlftxoJiJSOsSuCuS4OrOoQIzhwxvrDXSdkXt
	SUHiP4fbwpfeuDGzZZYBzb2MpY1ZA/40imyGpi8+f6FX9Fio4VwZTrnd83hl0xAf
	jdYuCV/3PYsrfsQaaPE6b5KHUWrJbr24PmB1DjelgkOIu0gu+9GzaLdVbnMb2jjw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku9xa3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:10 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BZLCa3858181;
	Wed, 2 Dec 2026 14:12:09 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv3rwp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:09 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EC51m52363530
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:12:05 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9704F20040;
	Wed,  2 Dec 2026 14:12:05 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4D4442004B;
	Wed,  2 Dec 2026 14:12:05 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:12:05 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:11:46 +0100
Subject: [PATCH 08/12] KVM: s390: arm64: Report fwregs to userspace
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
Message-Id: <20261202-smccc-v1-8-48340e2737b6@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b10273a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=UNoOYAkqjGl997_6_L8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX3SV1U4ahEv7a
 a2FmQzqeu1W4b/vOi8yBdBumiSzmsnYCUBdgbeTpoPPBZSPh63nY7ba0XM7rGHvpjtnTi8ogSEL
 l00sGxpM2hUAB2tezUzw8ZTM0YGaZctHYPiTrbXY8XxL4VnSFOQ9SoxSF/dt3t3eqPw2e3Klg/0
 oKMO/ZcE6zvOPZc4ZXqOZTJvhKUn+lowAZkW8IVx7vN1mpPNjd2v3y7GjOGz3fYIErzyQEJ+qe9
 7cN1dD0VK9/+8b+h8cNQD4/yWYh0me/dm5aEfpnZJZws9FTf6r/t0tolS/bAfO4rXrm5bgxL99o
 n8QMuknqTP8D9KaxvcgWUkw3Liw7TppNH6ytQd0/95eJ5t0I7mWCwxMuIwsLACCZ1Y9S2THMbUK
 qiCefwwxK53zrGCXOg9H+rEOxdMYccjwUPaCPUGdWLEyAGbZePF+BZNGbMffn9XH07wbbJMz1Uk
 ZUmurk6lLr+Hmca0Iew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXzKSey0qw9Nez
 U3ByZICbwmA4NIfn80WjaLAerZ8jp2uhz6jP4tZ5OonqSHe3QEUouMO1ykox4Uwvd0O2UVgidUV
 k2RBm7iVRQmPZGTz2L1P2zmsyRYN+6w=
X-Proofpoint-ORIG-GUID: V7UE3lLpxkQooUvY4iCL7MrNk9rVW9Wi
X-Proofpoint-GUID: V7UE3lLpxkQooUvY4iCL7MrNk9rVW9Wi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

Now that we have the firmware registers implemented provide the UAPI for
managing them.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
 arch/s390/kvm/arm64/guest.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/s390/kvm/arm64/guest.c b/arch/s390/kvm/arm64/guest.c
index bdc489a7c7e9..611ba625f1e2 100644
--- a/arch/s390/kvm/arm64/guest.c
+++ b/arch/s390/kvm/arm64/guest.c
@@ -9,6 +9,8 @@
 
 #include "feature.h"
 
+#include <kvm/arm_hypercalls.h>
+
 #define SVE_VQ_MIN	__SVE_VQ_MIN
 #define SVE_NUM_ZREGS	KVM_ARM64_SVE_NUM_ZREGS
 #define SVE_NUM_PREGS	KVM_ARM64_SVE_NUM_PREGS
@@ -306,6 +308,11 @@ int kvm_arm_copy_reg_indices(struct kvm_vcpu *vcpu, u64 __user *uindices)
 		return ret;
 	uindices += ret;
 
+	ret = kvm_arm_copy_fw_reg_indices(vcpu, uindices);
+	if (ret < 0)
+		return ret;
+	uindices += kvm_arm_get_fw_num_regs(vcpu);
+
 	return kvm_arm_copy_sys_reg_indices(vcpu, uindices);
 }
 
@@ -315,6 +322,7 @@ unsigned long kvm_arm_num_regs(struct kvm_vcpu *vcpu)
 
 	num += num_sve_regs(vcpu);
 	num += kvm_arm_num_sys_reg_descs(vcpu);
+	num += kvm_arm_get_fw_num_regs(vcpu);
 	return num;
 }
 
@@ -327,6 +335,9 @@ int kvm_arm_get_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
 	switch (reg->id & KVM_REG_ARM_COPROC_MASK) {
 	case KVM_REG_ARM_CORE:
 		return get_core_reg(vcpu, reg);
+	case KVM_REG_ARM_FW:
+	case KVM_REG_ARM_FW_FEAT_BMAP:
+		return kvm_arm_get_fw_reg(vcpu, reg);
 	case KVM_REG_ARM64_SVE:
 		return get_sve_reg(vcpu, reg);
 	default:
@@ -343,6 +354,9 @@ int kvm_arm_set_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
 	switch (reg->id & KVM_REG_ARM_COPROC_MASK) {
 	case KVM_REG_ARM_CORE:
 		return set_core_reg(vcpu, reg);
+	case KVM_REG_ARM_FW:
+	case KVM_REG_ARM_FW_FEAT_BMAP:
+		return kvm_arm_set_fw_reg(vcpu, reg);
 	case KVM_REG_ARM64_SVE:
 		return set_sve_reg(vcpu, reg);
 	default:

-- 
2.56.1

