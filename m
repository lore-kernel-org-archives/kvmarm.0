Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719587;
	b=NAT2E0wdD80t5FTj24+7KFGRZ+/OCAkpfeMbIzCQX2YmEs4uZqV3gkEP+UuVCO+JcZNF
	 LxdbXjXbjK5wHmxQr3p4nKk6fyG0yTHJQgQE9kecKDWgOay6RGfQ/rWFphcvGTmC918fy
	 Sy8DGHy1mfedAVwUBbXXvzvH9qUF1XPaxWsYVW7TbvkU9IxBrahoNrLX/8ucm3Op0TvUZ
	 oYf246nZOr0AL+LWsSO7czm4Zmor+QEHCnqL35chuBmgGKH4zSqeLwVEiRfQjrI5V+Uaj
	 4NML03A8XC6aSxrnNJbBr9TqgPRMHexrptXM3vxSsdctmzhN8pgGQrVIA9NxcBiO0xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719587;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RMbpy44ID/FDyX7c9IpQTEcUWfxg5DrIhI3S+uvizeY=;
	b=qPsgJ0aPlC0q8SjeZ9F41Id+UsK5PFRjbVWQ/IY1/30K/enooldL79XLhH+12xpVoTWC
	 9/MD2nIJn3wqnHl4U287IqQVMi4DYNPPKPfqsImaB12l7wC0cd7vZwuKMzasw7YDzWr5W
	 bD6Jl0zUkHLL/68UwZYZFe1mvhQ8G+8BXgthNXSWmf0Z80g0+q1Cn5Y4ybFXoQsjpJSVj
	 RQMGHbk6NncF/pibOxc7cX2/BSgIfJqW1DYbXvl+juetLeqTK49yt9NRS3IX+VdUkniQn
	 CYOueF/IjuJyUqMhfVyWacG46SVchCvaM2BhdptY/IzeAAWkfuCGtk5vCaMuupl+70g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jbZgi6od;
	arc=none smtp.remote-ip=95.215.58.52
Received: from mta1.migadu.com (out-52.mta1.migadu.com [95.215.58.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F91A606A33C
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 08:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F91A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jbZgi6od
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Sp3xdiEdDxdAHgTjvolho7hTDrlgqqZlPKrrGDCP/OY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719584; v=1; x=1797324384;
 b=jbZgi6odq19+L4wgFBhgpiArFKA2cGyHwdg6eejAlQmVxVj2+ChfW3Yvf/84w+wT37E1bXQQ
 vAV9vIyf9i7jj2y9JxEsEVsVyKFTjfA+pLWsROS2FXkZSy0j0KO+h3EZl75TUPkJ3IQcjs079QC
 ylTpqrZPKiBKuoGPSn228JPY=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 549089f20e28d94d;
	Tue, 08 Dec 2026 08:46:24 +0000
X-Mizu-Trace-ID: 549089f20e28d94d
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
Subject: [PATCH v2 1/4] KVM: arm64: Kill the VM if a guest enters AArch32 when it isn't allowed
Date: Tue,  8 Dec 2026 08:46:15 +0000
Message-ID: <20261208084618.2006915-2-fuad.tabba@linux.dev>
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

If KVM catches a guest in AArch32 when it isn't allowed, KVM clears
VCPU_INITIALIZED on the vCPU, and the VMM can initialize it again.
However, with the flag clear, KVM_ARM_VCPU_INIT calls kvm_setup_vcpu()
on a vCPU that has already run.

For a vCPU with NV, the setup frees the VNCR page if it fails to grow
the nested MMU array. The virtual timer's offset, CNTVOFF_EL2, is in
that page, and the timer reads it from the freed page the next time the
vCPU is loaded:

  BUG: KASAN: use-after-free in timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
  [...]
  Call trace:
   timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
   kvm_timer_vcpu_load (arch/arm64/kvm/arch_timer.c:910)
   vhe_vcpu_load (arch/arm64/kvm/arm.c:764)
   kvm_arch_vcpu_load (arch/arm64/kvm/arm.c:814)
   vcpu_load (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:179)
   kvm_arch_vcpu_ioctl_run (arch/arm64/kvm/arm.c:1426)
   kvm_vcpu_ioctl (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:4575)

Kill the VM instead, so that a vCPU that has run is never set up again.
The VMM can no longer re-initialize the vCPU, but a guest can't carry
on after one of its vCPUs is reset anyway.

Update asymmetric-32bit.rst to match.

Fixes: 469c4713d4802 ("KVM: arm64: nv: Allocate VNCR page when required")
Suggested-by: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 Documentation/arch/arm64/asymmetric-32bit.rst | 4 ++--
 arch/arm64/kvm/arm.c                          | 6 ++----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/Documentation/arch/arm64/asymmetric-32bit.rst b/Documentation/arch/arm64/asymmetric-32bit.rst
index fc0c350c5e001..c8d2c5ffdbc50 100644
--- a/Documentation/arch/arm64/asymmetric-32bit.rst
+++ b/Documentation/arch/arm64/asymmetric-32bit.rst
@@ -151,8 +151,8 @@ Although KVM will not advertise 32-bit EL0 support to any vCPUs on an
 asymmetric system, a broken guest at EL1 could still attempt to execute
 32-bit code at EL0. In this case, an exit from a vCPU thread in 32-bit
 mode will return to host userspace with an ``exit_reason`` of
-``KVM_EXIT_FAIL_ENTRY`` and will remain non-runnable until successfully
-re-initialised by a subsequent ``KVM_ARM_VCPU_INIT`` operation.
+``KVM_EXIT_FAIL_ENTRY`` and KVM will kill the VM, after which every
+ioctl on the VM and its vCPUs fails with ``-EIO``.
 
 SCHEDULER DOMAIN ISOLATION
 --------------------------
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b812020..3121434684d07 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1577,11 +1577,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		if (vcpu_mode_is_bad_32bit(vcpu)) {
 			/*
 			 * As we have caught the guest red-handed, decide that
-			 * it isn't fit for purpose anymore by making the vcpu
-			 * invalid. The VMM can try and fix it by issuing  a
-			 * KVM_ARM_VCPU_INIT if it really wants to.
+			 * it isn't fit for purpose anymore.
 			 */
-			vcpu_clear_flag(vcpu, VCPU_INITIALIZED);
+			kvm_vm_dead(vcpu->kvm);
 			ret = ARM_EXCEPTION_IL;
 		}
 
-- 
2.47.3

