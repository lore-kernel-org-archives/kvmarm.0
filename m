Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156287;
	b=CqHOCgyGkQv52uW01berigbeWnnSngPWKxh5ENH+EkdssWLBsDV+ReuQZA13QWsaMqWY
	 t0A0gclHTqc6HChiQhvVGoX12A5vXBiP5myKc6uFcCbuWQshjKk2/dykORNB0fQrS7LsT
	 5XUBdv1YPLk86UG4TWPRd909s8cg9HCBnSs4+QBGKcMCvBB4yJFLHCnhrxgKOkdjMn/xU
	 SOnJ9BtWz6TYWdso9xheDXCaXhcJG8EMW2J16wwAcVk5621y6NdT7gU2Qr8bxx0rdmY3v
	 lz2DMvJuroX/FHZPtEDuUnKJAzBTv0AphHa6VR9dPEVmi1SVYA4ilmso97+Zdpqybow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156287;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kwtG78uJ1IL3+tAPQx7BZAyVNMPrDXbxV/nn5kTvfbI=;
	b=kU17wg0X6CKSL7uhc3JuluTxlBC6Nj9rbG20S29pRN84b5a3p/jDvXQ4Gx2Lzw/zlWjd
	 PCpoyZ04iFf+Q2j6FnrUBOxS+mBScctaeT7WsPflRMBOJiKOmw+TzbmpstrXEsPlVk2Nk
	 0CmzqqYC5Gcfc/ycs4appCNsT50QgLXDoPPnjaCVHz7XQZjNPrwro3TCQL9NnIfIMKkLh
	 qdAY0DFDsiGvAfloSuN0EWxF/5ZCIRruJi7tHo8QudGmCRNzZ6wxKj8/b3WwNaaQgxbC6
	 D1zOD6R2R5K+8jeTTIGgc1PFW+L2SUdsjCKQv9I7QeyKJc4vR9mqAhiZpOTdLlzA7CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fezDGNJp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B0F56086919;
	Sun, 13 Dec 2026 10:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0F56086919
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fezDGNJp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 129511764;
	Sun, 13 Dec 2026 02:04:43 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 31D283F7B4;
	Sun, 13 Dec 2026 02:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797156285; bh=1wmc0g4CXr3dY1bRxbvbK49erZMlonArV+Xvb+/4ImE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fezDGNJpIRaRzMH7dOaCXdho9ln/Lfouz6Cv3miRj4BOCHhsGQx2FO0cuPfLtHy6o
	 t+BvSDIGvA9mOGxif8klVLA0OYwaQ7EXB8r+U8WeCCQJveHO9YiaqXS3QKxWCIhG/w
	 PYZ+l4LWeI906uIl+aNYJIdUKQqlm5GD780NNGY0=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 3/3] KVM: arm64: gic-v5: Don't make the vPE resident while in WFI
Date: Sun, 13 Dec 2026 10:00:43 +0000
Message-Id: <20261213100043.741587-4-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261213100043.741587-1-justin.he@arm.com>
References: <20261213100043.741587-1-justin.he@arm.com>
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

If a vCPU is scheduled back in during kvm_vcpu_halt(), vgic_v5_load()
makes its vPE resident and cancels any doorbell request. If the vCPU
has migrated, the next schedule-out can change the doorbell affinity
under the runqueue lock. With forced IRQ threading this can deadlock:

  rq->__lock -> desc->lock -> p->pi_lock -> rq->__lock

Keep the vPE non-resident until kvm_vcpu_wfi() clears IN_WFI, as
vgic_v4_load() does. This preserves the doorbell request across
preemption.

Fixes: 2111261ac1c8 ("KVM: arm64: gic-v5: Request doorbells when VPEs enter WFI")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99af..e27467b41c47 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -1171,13 +1171,8 @@ void vgic_v5_load(struct kvm_vcpu *vcpu)
 	u16 vm = vgic_v5_vm_id(vcpu->kvm);
 	u16 vpe = vgic_v5_vpe_id(vcpu);
 
-	/*
-	 * On the WFI path, vgic_load is called a second time. The first is when
-	 * scheduling in the vcpu thread again, and the second is when leaving
-	 * WFI. Skip the second instance as it serves no purpose and just
-	 * restores the same state again.
-	 */
-	if (cpu_if->gicv5_vpe.resident)
+	/* Preserve any doorbell request across schedule-ins during WFI. */
+	if (cpu_if->gicv5_vpe.resident || vcpu_get_flag(vcpu, IN_WFI))
 		return;
 
 	kvm_call_hyp(__vgic_v5_restore_vmcr_apr, cpu_if);
-- 
2.34.1

