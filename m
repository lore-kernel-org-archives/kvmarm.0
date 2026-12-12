Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036199;
	b=ogGoWkS/IPwpeEYmg859OyUeNNMfVx63TyGnK0HNQsSsmhOBiu0kiuz6hBdC547T9Lpn
	 kM6h/EBdZOjzS3Rn6/PPI8RInpltRGGFAUV/idyTFDCnMIV5AxqdtBL8UfFhDkmeqISzD
	 CfbnmCt0uJjf7QEfR/a5CS7lXpHJmfg2yU99XJlNt+1nLSwfuWdLS9EBvUtVlOWvisJSN
	 B5mfkPBikW7V/Y1m+cEgtHavlYxXXB9+Bcsr4IWT0/zWbsdyQnbrNv/ptKGVEdZD47EfX
	 4o6dSrzL6Ixa4mZ52dws2hslfDLQl16sva4xpQHBFh+l+FHopqC4PxJgvo9YW8OcF5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036199;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kwtG78uJ1IL3+tAPQx7BZAyVNMPrDXbxV/nn5kTvfbI=;
	b=Oy5YTYfVBgymQfMACMwo7V9ZzUkM0Zc5evEAG2MDwDK6inxQuXG7bt46zaXCaFQcTzb4
	 3Ge3WJ6GWFZT8v/2DiFpmdCG/nDhKuo3G+V5rY+AwxTficNHWIXBWvEfPJeQaFVRJOwhf
	 rx1H4CcXj1auu3g/UA8rqj7xNLm+HKWt+DLXVsUt8p/TRTz9+hlskNs553iUwAhY2OL7/
	 yP5KTWsjNOtjMq0kkTa330U9ZSipp+BOV8j7lbc+iRVE0HhRdaE9AeyWWY0PJ2U783Mvh
	 k8L/M4QiettW2uSnFlxcnWGHge02Hv22aFbMZ/EOR8KIM5EQ1GKHmF0OV7GcjFxxuGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rDa6LaNn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AB55606A31D;
	Sat, 12 Dec 2026 00:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rDa6LaNn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4C2B51476;
	Fri, 11 Dec 2026 16:43:16 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 493093F86F;
	Fri, 11 Dec 2026 16:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797036199; bh=1wmc0g4CXr3dY1bRxbvbK49erZMlonArV+Xvb+/4ImE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rDa6LaNndNLAdB76PuOvXhwBRXZ8Q8DxdnQoUQCBoMe7MaimW7AlVSTyEH/kDHP9E
	 m50m+QQrH2LO0CC+TL8A2awmNBWd5evfKiybu63OSctggs79GODbu6jJwdLiYVTAhV
	 kLaeICb2nAwa9NGjG2GLDpzOhGq1fVvTBbZzTVBQ=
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
Subject: [PATCH v2 2/2] KVM: arm64: gic-v5: Don't make the vPE resident while in WFI
Date: Sat, 12 Dec 2026 00:42:50 +0000
Message-Id: <20261212004250.1405546-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212004250.1405546-1-justin.he@arm.com>
References: <20261212004250.1405546-1-justin.he@arm.com>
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

