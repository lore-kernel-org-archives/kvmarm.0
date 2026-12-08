Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692291;
	b=G/VfiSgOYXtpd+4Qy9is5t3CdB4pNJGg7e7SYZr8fSd4RMbuhDOuS/nzLoS4vS8JMJVP
	 2rjOkrBdqnCPwfY/rkr+tCZkUGNQogzXmqWNeVHmO7UZ+10csrI41J842H1ycXyjqK9f/
	 7a3lnIGapjZzxwlCzsYcPiRAn23wDKb2buHCVmyFKSZ76M1Ehr+5hAyvmhEClVc2WXdcO
	 AaS6HnyWWPEzFYneI6aNMzX23K8tjc9aARIEtxsDZeCWlWmj61NUfTU/ykYILLUYA9LLO
	 9bBrGjbj2cB2lb01PPejeQHrYBaNjbb7cz9ko2ddUaKxB5cB8ekaVShM2sfo0UWRAhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692291;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3SekfZBlMlzZR6OzSC8pPlKHkOOKIxIZrV5rD6klOwM=;
	b=m1HbMNgxW4FQZ6GF+5j6GQeixde4LHpCu1kWb/CjwznDWvWMRoxuPHMdPe5DThzpFfML
	 80jJ2Jrm8McJamYMtA9nQrYRgFkhZ4jP4KCxmi9XtgCDFFHrTDYqjg67D03GG9RFgQ3bA
	 cPtynOLa/iSRWNqaS5kSQtAXCoAz+SX6kd6SL/GRlRMuQCgB8naB8YMn2M7HVVz7ks6dl
	 r1jVb5qvpn52Ed2pfCZhv0FneQjprPKlRhLr7XhibGAXPSpgnHZ60TGYxcDckBQb/76cm
	 xDFkq2wrMIzED1tMbAkdIOiaArn1cSVSVMv4cVL1bjzC05bC4d0MOREqoDlrf0GAryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=j3kIPH0c;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08606606A330
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 01:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08606606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=j3kIPH0c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796692282; bh=3SekfZBlMlzZR6OzSC8pPlKHkOOKIxIZrV5rD6klOwM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j3kIPH0c5tr/eM2WqDa9HqLg2rBmC48/6feETWkfBvYrecIkeuN+VaaftYPx3Xv3U
	 YOIA64UPFgqMNihsQ1LfOoSx1lNs8wqjGy4LnhDkQdMXgqs9rfOIBpP05tU1lyF7VZ
	 N0Dvjy/oP/4xM/FFyyJ76TTgCnOfx1kmy6Od9NW0=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2491DCD9; Tue, 08 Dec 2026 09:09:09 +0800
X-QQ-mid: xmsmtpt1796692277t2ul91cnf
Message-ID: <tencent_CB73E31AF8D22D87C641409E572C12799109@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GBn+l0xuAflt3C+PJ6G805qSs7T1cq1cEJK8sPh/6pJygd2wQJ+
	 N24642bqHWlk4yMVDrtApGF8jV4/xom1afvpV/dxPIMp5H0I7fZeF71SAu3hYprYOTJYzmIL84fB
	 vC7AKhrkUZuCnTT+d4D4T6uZxzDCCKUhmwl7PMlNT4itnGeMS6qBSJNyan8jI34V8XkNWFCnoXgS
	 CHHzhD+tWeP9OiZonWRD8ENbbkjHJejDQzG/zVuZ4tqs7ZbuTAp/4iW/75dbYrZbBjypApmpNBm2
	 4ljVxA/ul4sBBSNLqqqoc8jgUYsWEfD2UQtB3p2+1RyN30Um0FzwSqGZGMY7fGBj/ZWZHkGpHUAf
	 nWFMUsyOWJhpfGb9F1+B+Oeac+m4Kkr3TP6buIBFROMjFNdKCjUWx1qMWa4jojbDnI/ZjDT4tS5C
	 +Zja5TmLh6gmCrsLxcJ4qsBLL6ncvet8wP7xo9vatydLr0+fOwd9QsOvZE/Fs6vTMFYIgDRN+PG4
	 qiwca9AnMFrElrmCAt8+qek9/NKwdKQexhfNiNvtqjUvwOmwLMc1ykqKc4IcwdG7v8H077Yiem7Q
	 M8JpruWmtrFxCZX0Ih0Bow6g0w7qn+Hrj9PLKUDE2ZK30FuqD8dR5bkAuIiCowJZy5sV9vkdoe5a
	 CoIqwNmTEfvrXMegRJgJoKvm20PtH/wsl/Frt70v52HgqiEd82zNTZhVRXoX7n4Vypp4bN2e4HZX
	 C/KgmwknTl20Rc07UP/0Rp6QwO63jTLTify6hJViw71dt1/N77iiF1CCpLUyGTFJ9n4JN2MQSfDZ
	 siNbfau8EjPIFzR13XCr+IPY31xuayUW4NJPOCZoW5L7YeKTtPiKAAZBpIT9m78X8+Qr7tqXw/oV
	 eGSLMN5a38e4DopiDR7tS9SID8yS78fwta2ZuXWYSGUW2qi/qnlIsVViE9TDLmT4O+WJp6yrq1Yh
	 RqetF1ZVfYJ50ZClWW6x5y7aSI7guKinUZqEx1Fad6rEQkj5DpD/Eqp2RxktktWUA2hR6w9JTlyN
	 Hmkfeb/rPKUQgFkk7RENameg5ac6aD37AsVbmGYQ==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Minhang Zhang <sesame_h@qq.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] KVM: arm64: Only clamp MTE_frac when the VM has MTE
Date: Tue,  8 Dec 2026 09:09:04 +0800
X-OQ-MSGID: <20261208010904.51444-4-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
References: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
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

From: Minhang Zhang <zhangminhang@kylinos.cn>

From: Minhang Zhang <zhangminhang@kylinos.cn>

On a host with ID_AA64PFR1_EL1.MTE == 2 and MTE_frac == 0xf,
set_id_aa64pfr1_el1() rewrites a userspace MTE_frac value of 0 to 0xf.
This preserves compatibility with older KVM versions that hid MTE_frac,
without advertising asynchronous tag check faults that the host does
not support.

The rewrite also applies to VMs without MTE. For these VMs,
sanitise_id_aa64pfr1_el1() clears both MTE and MTE_frac, so userspace
reads MTE_frac == 0. Writing that value back changes it to 0xf, which
does not match the sanitised value of this non-writable field.

When restoring the register to a VM whose ID registers have not yet
been finalised, this causes arm64_check_features() to return -E2BIG,
which set_id_reg() translates to -EINVAL for KVM_SET_ONE_REG. This can
prevent userspace from restoring a VM even though MTE is disabled.

Checking the VM's MTE capability alone is insufficient: nested
virtualisation also hides MTE and MTE_frac, even when that capability
is enabled.

Use the MTE field from KVM's sanitised ID register, which includes both
the VM's MTE capability and the nested virtualisation restrictions.
Only apply the compatibility rewrite when that field reports MTE2,
leaving MTE_frac at zero for VMs where KVM hides MTE.

Fixes: fe21ff5d4b46 ("KVM: arm64: Make MTE_frac masking conditional on MTE capability")
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
Changes in v2:
- No code changes; add Fuad Tabba's Reviewed-by and renumber as 3/3.

 arch/arm64/kvm/sys_regs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 3eb872c11428..bdb8da50d74f 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2364,8 +2364,9 @@ static int set_id_aa64pfr1_el1(struct kvm_vcpu *vcpu,
 			       const struct sys_reg_desc *rd, u64 user_val)
 {
 	u64 hw_val = read_sanitised_ftr_reg(SYS_ID_AA64PFR1_EL1);
+	u64 vm_val = kvm_read_sanitised_id_reg(vcpu, rd);
 	u64 mpam_mask = ID_AA64PFR1_EL1_MPAM_frac_MASK;
-	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, hw_val);
+	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, vm_val);
 	u8 user_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, user_val);
 	u8 hw_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, hw_val);
 
-- 
2.25.1

