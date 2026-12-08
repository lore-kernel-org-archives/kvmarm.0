Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719592;
	b=IGQJ4KNQ9C0sV8SoD61DT4knAIgXKT6x749o+Kd9KJkI2Dhz8VT9Fol1wL1Rd1ezpL9L
	 eN+yIpSfreJ1eklOSUtVpmMyGW30uEw54tsooH1pCjGICQDWkU7DyvYbXOf7md6VjL5tW
	 pTptdYuSMuTPORgtXZfoEyQtAv1wyYB1GS4w8MncwbmlfGG34HByHtZJwAD04SKVF3IhQ
	 rWBsRV5AyfEpNuUTjsU3G/Rhm0wW7GowCi94KDE5vdMsjC6N9PudOq2XzHL6dhjv6FY6a
	 RdwqA9uXTBA4azIej0GQUK/mykrYwYLOUVK1pE/Av1bgBqbq+tZDANzzmrPAx4dprCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719592;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PPpmaDFfcUh2+HlrARq35jaC4r/IdORcVEy7KziGolg=;
	b=q7nQwB83tZaYuLsrr8So4QjkoV6Qr1TG2ny/8rpnP9nSzbf7N7B0YGsAyssV2OTnhDIu
	 A7ftuNpAqrxZFjsnwLMBXnBSxRffhicuGxVbbhanH/Z60TEb2Li9y8MvIiWjjztsDRDRZ
	 EhQlXaU2DbpoLbDmH8eXp57f8L9Q/Jq5owf7X3wBKBbTPs4RFupPAI5sCjTKKE56gV1Qo
	 YCQb/27tSNVGj3G299t2cx9e1LclzXjmUisdIsNIWZDyoWQ6Ps2r3RXB/DObG6BjFQFtz
	 vU82kjlZTlXwQPO1MEQvgSuuY8VxvqiX7QLL/G78IVjPxutXCdTYDIGiz9Diwbjkd9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eVVGEvoN;
	arc=none smtp.remote-ip=95.215.58.67
Received: from mta1.migadu.com (out-67.mta1.migadu.com [95.215.58.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3DB606A68E
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 08:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3DB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eVVGEvoN
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=k14QExqC0QH6QkXHM1MLEeIARGhlNtWM5ID+3eQ6kJQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719589; v=1; x=1797324389;
 b=eVVGEvoNyhNSZqMlcqw/NP5z38Dn4PAxnqkfzOrjHC8KxITdP9jxfOvCUnuLnPgtQXVOXzkX
 3ExtCYQ/xsdAiOoBVW4KStaOL2D248GulqKXYaicyLb65mpHI4ltS3hEbL2jLEzczOgEePt3j+m
 sCAHh9WWdPPt9LQG8K5g7Pls=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 466a2e45614013ad;
	Tue, 08 Dec 2026 08:46:29 +0000
X-Mizu-Trace-ID: 466a2e45614013ad
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/4] KVM: arm64: Use the VM's ID_AA64PFR0_EL1 to check if AArch32 is allowed
Date: Tue,  8 Dec 2026 08:46:18 +0000
Message-ID: <20261208084618.2006915-5-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208084618.2006915-1-fuad.tabba@linux.dev>
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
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

When the host catches a guest in AArch32, it kills the VM only if the
VM has NV, or on an asymmetric 32-bit system. A protected guest isn't
allowed AArch32 either, but the host doesn't kill its VM. EL2 fails the
run, and the next KVM_RUN runs the guest again.

Replace the NV test with a test of the VM's ID_AA64PFR0_EL1, which
doesn't have AArch32 at EL0 for a VM with NV or for a protected VM. If
a VMM removes AArch32 from the register, its VM is now also killed when
the guest runs AArch32 code at EL0.

EL2 clears VCPU_INITIALIZED on its copy of the vCPU when it fails the
run, but never reads the flag. Remove the clear.

Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/arm.c             |  2 +-
 arch/arm64/kvm/hyp/nvhe/switch.c | 11 +++--------
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 3121434684d07..1cde977074fc3 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1325,7 +1325,7 @@ static bool vcpu_mode_is_bad_32bit(struct kvm_vcpu *vcpu)
 	if (likely(!vcpu_mode_is_32bit(vcpu)))
 		return false;
 
-	if (vcpu_has_nv(vcpu))
+	if (!kvm_has_feat(vcpu->kvm, ID_AA64PFR0_EL1, EL0, AARCH32))
 		return true;
 
 	return !kvm_supports_32bit_el0();
diff --git a/arch/arm64/kvm/hyp/nvhe/switch.c b/arch/arm64/kvm/hyp/nvhe/switch.c
index 89fb9dd351ad5..7c11e9efb4bed 100644
--- a/arch/arm64/kvm/hyp/nvhe/switch.c
+++ b/arch/arm64/kvm/hyp/nvhe/switch.c
@@ -255,19 +255,14 @@ static inline bool fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code)
 	 * AArch32.  The ARMv8 architecture does not give the hypervisor a
 	 * mechanism to prevent a guest from dropping to AArch32 EL0 if
 	 * implemented by the CPU. If the hypervisor spots a guest in such a
-	 * state ensure it is handled, and don't trust the host to spot or fix
-	 * it.  The check below is based on the one in
-	 * kvm_arch_vcpu_ioctl_run().
+	 * state ensure it's handled, and don't trust the host to spot it.
+	 * The check below is based on the one in kvm_arch_vcpu_ioctl_run().
 	 */
 	if (unlikely(vcpu_is_protected(vcpu) && vcpu_mode_is_32bit(vcpu))) {
 		/*
 		 * As we have caught the guest red-handed, decide that it isn't
-		 * fit for purpose anymore by making the vcpu invalid. The VMM
-		 * can try and fix it by re-initializing the vcpu with
-		 * KVM_ARM_VCPU_INIT, however, this is likely not possible for
-		 * protected VMs.
+		 * fit for purpose anymore.
 		 */
-		vcpu_clear_flag(vcpu, VCPU_INITIALIZED);
 		*exit_code &= BIT(ARM_EXIT_WITH_SERROR_BIT);
 		*exit_code |= ARM_EXCEPTION_IL;
 	}
-- 
2.47.3

