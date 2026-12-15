Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350944;
	b=1nQZBqjB0T3fE4TloKLejG6MKv9iVztCWs/nWLkQQoe+8D7JH1gfyPjlqRHXg7CCVTC8
	 1sR0V+NH+B0bIb6Q/W/iRfsyNWu/+cQJZ1QJcjPW0ZeatakbyfGnsHxJRTVdirqvzds60
	 Pf0YrP+vUc3cgxrSxnoTciTvVc4vMqIymzGtdBgZMi59Q3cVPv1rltdeA/IFiawfB1WX/
	 u2F0R6CDX6KZnHi41STUE9CQdaAt7T9LxQ6L/I6kdKh2v8+WIFqXBBlHSiqoZG70qjv5g
	 gzVG9qJgxs64ZHAibP4E9ldBD9b4tgZqDIA+4c4GKNcxQV/FkXxnnYIt44yZKJ4Mo9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350944;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=usA5y4PWzAN05WzTUHMueU8RhC6nroAfcO7Pb7atUMc=;
	b=Ebj87NcwURfpUGlCd5CqrA54Cm1AD9jNsqCz6NSfJPjthHdYtOYtKL9I5Eig0/hnxlsi
	 MaVLOHMCJMAD037GJpcKudGtKLyy0/7f1KXhW+RbzM2AZcbDwfaW9X4rNzXUOa2XDM4BZ
	 i/AW9jsf+M+5P9zWhigTEjmtvAR2CgzTsYVcVavAsxFyuRORV1vPcXZKeTce2boJmsxRK
	 aaqyT929ikywGL+7SgCLdlGpcWNA5zWU5UFy80HTzqGmCyHFjLNdvQzlSXFBR39v1w0jf
	 2c+Gx/0B5V9OVpD2CVynXfn3a1vGH3NNKCA0xMM/o1EZRYNhNgLKiyFDLxBFL4lf1Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="ceI/9WVy";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50432606A331
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 16:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50432606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ceI/9WVy
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D7D75497;
	Tue, 15 Dec 2026 08:08:59 -0800 (PST)
Received: from gentoo-vm (kajpuc01-mac-mini.manchester.arm.com [10.33.9.44])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 48F483F632;
	Tue, 15 Dec 2026 08:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797350942; bh=kL1id6KmI6cV8pOFKZ/rC5e6/V+9uSiUQm/d/D+Hmbk=;
	h=From:To:Cc:Subject:Date:From;
	b=ceI/9WVyfkXPLjDD/UFCQonh8KPepKage+uuHbtGQ6JZuPHHNIZkv2wNhCsU7zhlG
	 H924itAqrVSz3ApXZnWqRi+Gty08kvdaN567tfCb1H35yLob4nVyF/+j/6C5YtzeOg
	 Q0oGIrO9j0ZkVyv3BBmw/IP4QkdpuYqbyR/Z6X3s=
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
	stable@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH] KVM: arm64: nv: Apply L1's ECV trapping at L2
Date: Tue, 15 Dec 2026 16:08:25 +0000
Message-ID: <20261215160825.947831-2-kajetan.puchalski@arm.com>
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

We expose ECV to guest hypervisors, but currently do not respect their
virtual EL1TVT and EL1TVCT settings. Consequently, a guest hypervisor
can request timer traps, enter L2 and have the traps not materialise.

Consider the relevant virtual bits when deciding whether to set their
respective hardware traps, as per DDI0487M.d D24.10.2.

Cc: stable@vger.kernel.org
Fixes: 8b0b98ebf34d ("KVM: arm64: Advertise FEAT_ECV when possible")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
---
 arch/arm64/kvm/arch_timer.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba499aa5..f7eb93c9ee74 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -848,6 +848,9 @@ static void timer_set_traps(struct kvm_vcpu *vcpu, struct timer_map *map)
 	if (is_nested_ctxt(vcpu)) {
 		u64 val = __vcpu_sys_reg(vcpu, CNTHCTL_EL2);
 
+		tvt |= (val & CNTHCTL_EL1TVT);
+		tvc |= (val & CNTHCTL_EL1TVCT);
+
 		/* Use the VHE format for mental sanity */
 		if (!vcpu_el2_e2h_is_set(vcpu))
 			val = (val & (CNTHCTL_EL1PCEN | CNTHCTL_EL1PCTEN)) << 10;
-- 
2.56.1

