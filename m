Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291843;
	b=2KtX6a+inS0KgE06iKtKjNKr1BeO/orwf2YO+uremvp7U8uIe6ToHR42G2ikhhMskwaK
	 GAz9mCfywlPPovf9rY3B62w9lr5q2MopgYbd5kgcH2K3eQQfx1umuSlGyb9J4Co9KteLf
	 uCqRIP4hoMfsMbRh21gWVBuGcD4eJBNKF90DWpw4wnOqvAOYA93GcjEh4vsU7V/tY52Mx
	 W1qkpQrYRI5cA1CqG812wvwZPlkvdl/GyHTQGvmvkIoA8ywNldyjrL5i0RF0a9H70UfAe
	 za3yUSFJKAYXuzek1H3ZsXl1cKRNPun+gO3aSOdCbq+Ba49RahTNqK0Qeawikw5TQ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5rin9Re8nvaJUMhHGdxWULnH1Ue5/omjwiqOFMCZAVA=;
	b=QX5S44iuiUZy6h1ncPcQIornH1sf73cXvmq6ZLEgFbWdIE7NzxEP05FUgjRkmAdUmUqO
	 Jnz06REXZAwhF8WSft034M1faBDR5V3GCkCcr1RIOYK3eZJL9wmxh0IUQqpSUSjMx/ssE
	 Ax8OlMil5zWVBvzbgDzd728dxF6AR0UGT9TV28cp6IuYQNiYqF5C46BdCLpwSo+jZz68J
	 PfpNtgDZJfHYilBDxpM5y6JyubswuCb05GKZyeMDDmvIVGB/A8iAn8jLcd0zJhGLP7Yju
	 NtBCUAgT72F08th1UESlLjkWX9UutdoDr2CCh+XO/3skAAavK12yRWd3jUhYCNwNuQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deEpT5EU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1113606A33F;
	Thu,  3 Dec 2026 09:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deEpT5EU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092331F000C1;
	Thu,  3 Dec 2026 09:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291843;
	bh=5rin9Re8nvaJUMhHGdxWULnH1Ue5/omjwiqOFMCZAVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=deEpT5EUsQTXULOO6YqjukUIzXFS7FrH7E2w1OSDSCSzs+1YzlD6IYeM0oPojr92h
	 RHWnZtPHU2JL/ZZF0gIMAz2sAw8q6DNF2cVLE0RBO/nTgjHAwyGMhQ3/irMuvcnDgQ
	 9C340wJB1MYTFNvkZmTkBol/Ooyk5Zj8BX71OoMJG3m2DfVlGd1JfKMh7enGd9svX3
	 tHmNWxhzKEMF8aDm/1mrkjhyn+8t60O63YxV3s6tsbFzRDOc85uowKziJZy+FDkPs5
	 yfAwJVQVGV5mMu7tWSIR8LJy8ZhcG3d9iVUKiZCSnvxqnbLqe2lnq/9oeXPjA5p9GQ
	 NIcQTbb57OMxQ==
From: Arnd Bergmann <arnd@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>,
	rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <sven@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/4] arm64: kvm: save and restore ACCDATA_EL1 if used by host
Date: Thu,  3 Dec 2026 10:57:00 +0100
Message-ID: <20261203095703.655796-2-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203095703.655796-1-arnd@kernel.org>
References: <20261203095703.655796-1-arnd@kernel.org>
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

From: Arnd Bergmann <arnd@arndb.de>

On machines running KVM guests, KVM already handles saving and restoring
ACCDATA now. If the same process uses SVA itself, the context is restored
upon guest access.  This only really makes sense if the host device using
SVA is attached to the same SMMU using a single stage translation, and
another device is assigned to the guest VMID for stage2 so it can use
the stage1 translation inside of the guest using ACCDATA as PASID.

Assume that the host context needs to be saved and restored whenever
both the kernel and the hardware support the feature. This assumes
it is cheaper to access the register unconditionally than to
check for 'current->thread.sctlr_user & SCTLR_EL1_EnAS0'.

Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..43c020ca3d8d 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -143,10 +143,14 @@ static inline bool ctxt_has_accdata(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu;
 
-	/* The host never uses ACCDATA_EL1 */
-	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) || !ctxt_is_guest(ctxt))
+	/* The hardware does not support ACCDATA_EL1 */
+	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA))
 		return false;
 
+	/* host only cares if SVA is enabled */
+	if (!ctxt_is_guest(ctxt))
+		return IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA);
+
 	vcpu = ctxt_to_vcpu(ctxt);
 	return kvm_has_feat(kern_hyp_va(vcpu->kvm), ID_AA64ISAR1_EL1, LS64, LS64_ACCDATA);
 }
-- 
2.53.0

