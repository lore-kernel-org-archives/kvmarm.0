Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743543;
	b=0C9Oz2S4X56K3q1dATj/W0Ze39Byp61YWj12Q8dBAgd/pn5G1DWvowxfLzhJB7sPIgCk
	 BnWD+whFF7yzoyE5HGlmK7R9jPvnTm8vcRw8bVg0uLVx9SFBVsHupdoHftXi3TuksGcxx
	 TKLCq8R7Oj54nkMP3Ra6ORMB2ztNTuNEInsCu1camjAaF8TTpHwBshLg6+YPG03m8iFVD
	 Al0NAgBB25Q69rwJ00IpsJejbjU6zdn95ySh1dbJm6zS3hv8q2I6jP4tr4cxvZ2GzyhGi
	 7rk3R4HkyLKzpNjnFUnPMyVxrXGjMI5IFAyFieixAOFGXT4sSJYVxlyDtUZ2TgsaeVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743543;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cuh9lfYhQTX173QnJCeg1gJf1p8kSJXwaq//efn1+bg=;
	b=i8DXiaUxQbksvEEgyn3HD/nGWnfVbRNU+wzdZYPYuZ6X/zXSGa2qdTrwNfzMOHhqto/e
	 i2W+SP3AKxeJHsoh3vx18p4mY/gzU2owNsdZRtUMTTWZDGieiL9gHob5kIWE8USmtgH85
	 3hTVsi2BGMaf5WS4psZ1FiOjPikJKVnRTZgwjop5CJXe8Ap9DF9xUXad2WPYTZ/8RR2ZX
	 U9n2QzybQdDCOlQVqq5CFTxG2dIEt1U3UkEaf5ONdX1uH1RYN10+aYqu0J4o6/YAEj0L+
	 gcvYHae2Iu9Qw1zj3L+7NMOjnj6hdzumZA9O7K6qq6vdRxoyrW2Xoyn+hUJqSnnS0HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e1FeXWGC;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48B69606A31D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 15:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e1FeXWGC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6DE601476;
	Tue,  8 Dec 2026 07:25:39 -0800 (PST)
Received: from gentoo-vm (kajpuc01-mac-mini.manchester.arm.com [10.33.9.44])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 933C23F632;
	Tue,  8 Dec 2026 07:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796743542; bh=yiGvN7Ls3CqIGD0csEmGnYZuhCuacBcXaX/fvtSNwDg=;
	h=From:To:Cc:Subject:Date:From;
	b=e1FeXWGClWe8JC+TPbUZrls6HKLdcp6rrxksUym5q+gm94wzVaaSccwjLqqUpYgbF
	 BPb5AJ1bdc7naEVloRu5X3e8yby1DphYX2rXNbTyzaZBDGlRyba/dc2sTUQLTyPyrM
	 8Klr+aZfSCIc+JiOif5E0VzfEQSttOfrWe0ixGXs=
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
Subject: [PATCH] KVM: arm64: Fix transfault level in setup_s1_walk()
Date: Tue,  8 Dec 2026 15:25:21 +0000
Message-ID: <20261208152521.703937-2-kajetan.puchalski@arm.com>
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

All 6 conditions in setup_s1_walk() which result in a goto transfault
should, according to their referenced Arm ARM rules, be generating a
level 0 Translation fault as opposed to a Translation fault at the
configured starting level.

This is in contrast to the transfault label in walk_s1, which should be
generating a Translation fault at the current level.

Fix the transfault label to generate level 0 faults accordingly.

Fixes: dabf9f73fed8 ("KVM: arm64: Report faults from S1 walk setup at the expected start level")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
---
 arch/arm64/kvm/at.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 30d8f062b2c2..b4da308ff532 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -422,8 +422,8 @@ static int setup_s1_walk(struct kvm_vcpu *vcpu, struct s1_walk_info *wi,
 	return -EFAULT;
 
 transfault:
-	/* Translation Fault on start level */
-	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(wi->sl), false);
+	/* R_YXNYW, R_SXWGM, R_VZZSZ: Translation fault at level 0. */
+	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(0), false);
 	return -EFAULT;
 }
 
-- 
2.56.1

