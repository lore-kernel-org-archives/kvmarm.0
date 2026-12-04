Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389258;
	b=L9EU56fHbidb6DHCgSS+YgRRkjqdgvkfmuGqukXg9NS8ZrIVneUKaTV+H7QQmpusPBZk
	 GqM3YuQIoxuOnRIxQ6W6N1b1Uh8QjMMMaglrZtixIxzNUGCl2BUqo2gD+/XSQPBuZfHjV
	 3+yVP6EVthQDgYh2vmtlgJWynuwoSQtKqCNQAu/lFd6QXrkCSpOR8vQg558nxefXptoFb
	 u8ljjLnEa9SGRrEB8NG7OesJU42zcEJ24dXDK7EzHIlCbID8U3KrnTR1v3yxC05PH2OR9
	 rOih7EufcKUYt+UkgGmSt2C9jdpa0cpY4knZVNb0E05+t4o2u/lQJHnFiptZwbmqPig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pWNsHIY1lG6U6jss7FvjXEnX2SNSOxOoDyY34PTaF4Q=;
	b=PIL/jym12soxyGbQ0xkVdplIAqiVmABA7B1+RshvPhDLNN4k0y7DDzva1R+bK8kfxAr7
	 gAD6YU8FZ+uSA/amhTToX8TsKgMRzJzUmzlhBLhzkQiy6j57AVrMfu8Cu0YB4oo85ehKx
	 QG5B1E7sMqd4cvsmYCroLJFlEN9YUZw6zJXGTkgVBqIZYU2XyTu4ZAJsWcihKZliveW2j
	 ano48X7W7O+XA49Dt+AR2XL8NmFYQsOKk/HBfPx8x6ZEpj1b5yRFnIfryDAIWBAq2T1ME
	 QgxLGi+6LQZ2n+y0PmW48eDd+Ui6yQTqjUF+n7R+nboG9ry6W8R0QqjHQoFbkqP9Nkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rd70gApt;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CE7606A322
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 13:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CE7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rd70gApt
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZ2JQ2003204;
	Fri, 4 Dec 2026 12:59:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=pWNsHIY1lG6U6jss7
	FvjXEnX2SNSOxOoDyY34PTaF4Q=; b=rd70gAptEpZ8cyXpj48iO6dYccArYFjx0
	J4NfmmzocJ9OoFD57KTZY9pPOdB9M17JzKEi3ZALBtY6lVX3+TuYpcBeg/tjBFPu
	5Z2KwnrRHYw4yJuwnt9cs5UPrfhJAhKLjS48VyfmXrPEowtmQRMXWr8/+Kerdb68
	GnwUt6tICcSUeLrAW2jM+DE3vSQfj96LnlE+5BR7Ex17ihciAEFipxezsiAAwJvt
	xp82uL9iRkfRZ2L1Us+BssffLLW36tM0oR+AIonTmsjc15yIusC6dBQLyUeQWOCm
	O56TABcl71B5TZpyOUXCQ8Rkkv2w+Qu+o4CPAPY5CvWi8Gyuu25YA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg1kuh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:59:51 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJIJ62050949;
	Fri, 4 Dec 2026 12:59:51 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9cwkf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:59:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CxlUB45613452
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:59:47 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 11DA020043;
	Fri,  4 Dec 2026 12:59:47 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 965EB20040;
	Fri,  4 Dec 2026 12:59:46 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:59:46 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
To: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev,
        joey.gouly@arm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
        catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
        gra@linux.ibm.com, borntraeger@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, david@kernel.org, hca@linux.ibm.com,
        gor@linux.ibm.com, agordeev@linux.ibm.com, svens@linux.ibm.com,
        fritz@linux.ibm.com, ggala@linux.ibm.com, hari55@linux.ibm.com,
        brueckner@linux.ibm.com, nrb@linux.ibm.com, Ulrich.Weigand@de.ibm.com,
        arnd@arndb.de, pbonzini@redhat.com
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, Steffen Eiden <seiden@linux.ibm.com>
Subject: [PATCH] arm64: Remove unused gicv5 include
Date: Fri,  4 Dec 2026 13:59:45 +0100
Message-ID: <20261204125945.4088167-1-seiden@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-sysreg-v4-6-a6318d18aab5@linux.ibm.com>
References: <20261127-sysreg-v4-6-a6318d18aab5@linux.ibm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: -_OuRuB4twJoh3f4VIOWHoYrgkI2L3mA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MCBTYWx0ZWRfX5eh1AxXjjiSW
 ZSxBVovIylbqoVfS54uGrABk0EHR6ckgXB5y/2CrgIstTzj7H2PrrDcELbg3t+lMu13LU59RCS1
 lpqC8ZTO200rNNd0XKikdl4SsNP/RaQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MCBTYWx0ZWRfX/+E3sL4NPXBy
 w95/YSVLBINec3q/sE2anImFgqHd2s+zdLGHSgVmsf95tE6V4c8WRO4deiE88/OANsRqlv7XsAC
 VIBEJz8xAfw8vUO4RVb+atw0JgJBpyhRcGd5HjWNTG5f8gINIedtHfbHC51a5x4JPAWnVr+WsIN
 +r03xhSnYmS1h8GAP2tCBuot+Y5cAHo2IiAjl7KfKPjnl57xXWW6K7YxB3v95wnSkB0EXge2m2e
 1V2gH2WxHqJMM6d+j7edowYVE0p14A2c+ozvi/3zjGikLvM1dsHJCdxfgajlvv+1lGh6xIGniik
 Aom1Dz9x26D8kknVSZCVHuDz0Tiy1As1auVGsnwa3mtzZStW7r/EDImkWVQ75IQNZt7AkfFG5rA
 kOc/TgSJW/MHc6l2x0XwSHVnw9qOfJJFCNAWRwvbH5Ukv9G6U/SYMejt5AT9AyW91ucXs3a61Cs
 H4Qlt7SoSJElJTOPDxg==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b12b947 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=00yBYZWjQOwLG7g3P7QA:9
X-Proofpoint-GUID: -_OuRuB4twJoh3f4VIOWHoYrgkI2L3mA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040050

The removed include was not used anyways and hinders s390 to include
this header.

Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---

Fixing up the picked patch [1] as per Marcs suggestion.

based on kvm-arm64/sysregs-s390

	Steffen
[1] https://lore.kernel.org/all/20261127-sysreg-v4-6-a6318d18aab5@linux.ibm.com
---
 include/kvm/arm_arch_timer.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index dcffad87b88f..6d8aa34ba78e 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -10,11 +10,6 @@
 #include <linux/clocksource.h>
 #include <linux/hrtimer.h>
 
-/* no GICv5 for s390 */
-#ifndef __s390__
-#include <linux/irqchip/arm-gic-v5.h>
-#endif /* !__s390__ */
-
 enum kvm_arch_timers {
 	TIMER_PTIMER,
 	TIMER_VTIMER,
-- 
2.56.1

