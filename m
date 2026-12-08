Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739219;
	b=mUkFAIUDJQurZKSexNAp583t3ttzPe61yWYj+GBx8TOy4o3kYu16+GGmh/SSePndk4OR
	 QHMH0uvPR4LFelsek26lqkzY0ORIlGSrG+29peOIb/4F/O06c95gEyDUrW2eLVE0r7v7L
	 5QbyyRq4feAQN1oviXtKW1ZPPZ9saQzjBj5wJMtWPCAHfBwoE+uBteWzi6r0noL0xLyIb
	 9OEYi/PMyBAriem3uCgipSFB6ctaRU51safmafzDfoklRLKSR0nwdmTDaJKiBKrIri4Ta
	 eluh4LTr2m+3yoi4lbmcz9TUGL1+4t8AbCCdbwKwfkGj3isGbjPw9RCFn1qmX7/rCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739219;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VimKZ2WOo+r6WC1UgdoUZuhGQU5PxWVllAIWTPZ/UgU=;
	b=fIwJRJBZQzf+ZrBKm5ttwSXsspNmbJvDfsXKIiZTX0PT8tGVhDI+TehfPazbzLWKQRUe
	 dvouHBrr3jN8tvbO5oa/Vf5Fb0x99M0aCdXoxrvHYCvjYKVnenREW50lx/ibmqE/wf8Pr
	 03H/2uWNEPnp8ZApFxmw6qHgHxDxBAVnCbhlmgyp1tfSGNY8LEfzQJtZD7mR7NAgBf9bV
	 +rqsYOxpRDi7sT+5WenwImm+B6OipfoVNju+jQGkkfIjeQWbLvkvaB63+mfnM2tJPEBeK
	 FUM9heGwhAECti/OeUyEfvKL6rnEtMKWEBWtzTpGp9k68tLtCeQRF8+6Ckx4INVvJ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d83iHo7m;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73E59606A68F
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 14:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E59606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d83iHo7m
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E45611476;
	Tue,  8 Dec 2026 06:13:32 -0800 (PST)
Received: from gentoo-vm (kajpuc01-mac-mini.manchester.arm.com [10.33.9.44])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D13C63F632;
	Tue,  8 Dec 2026 06:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796739215; bh=EotoGhUED+mDb4AqTU3v9le279t7u09ATa6SYV4xtEs=;
	h=From:To:Cc:Subject:Date:From;
	b=d83iHo7mr/u8BZDV2hEoDIZrrHCCdQa8d+Axw2QnNoYmesBHWpNwjyIOwqpqmnrVN
	 zjYxWkNaQQsO2VaD6Tcfn45GYbWNRHJwCNi53IFY7b86vEK3BITvR9qTe4GLhb+g5R
	 2nBfyDPZqwIY7h3QNjhL/3SMOKJ6IN5IHHp4I/gk=
From: Kajetan Puchalski <kajetan.puchalski@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Kajetan Puchalski <kajetan.puchalski@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH] KVM: arm64: Mark HACR_EL2 as non-VNCR
Date: Tue,  8 Dec 2026 14:12:27 +0000
Message-ID: <20261208141227.696880-2-kajetan.puchalski@arm.com>
X-Mailer: git-send-email 2.56.1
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

HACR_EL2 is marked as a VNCR register, despite it not having a VNCR slot
and already having a non-VNCR storage slot allocated to it.
This results in the "bad_vncr_trap" path being hit on access.

Fix the register classification by marking it as access_rw.

Fixes: 9b9cce60be85 ("KVM: arm64: nv: Add EL2_REG_VNCR()/EL2_REG_REDIR() sysreg helpers")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
---
 arch/arm64/kvm/sys_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..b1736b56ef38 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3860,7 +3860,7 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	EL2_REG_VNCR_FILT(HFGRTR_EL2, fgt_visibility),
 	EL2_REG_VNCR_FILT(HFGWTR_EL2, fgt_visibility),
 	EL2_REG_VNCR(HFGITR_EL2, reset_val, 0),
-	EL2_REG_VNCR(HACR_EL2, reset_val, 0),
+	EL2_REG(HACR_EL2, access_rw, reset_val, 0),
 
 	EL2_REG_FILTERED(ZCR_EL2, access_zcr_el2, reset_val, 0,
 			 sve_el2_visibility),
-- 
2.56.1

