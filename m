Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653766;
	b=ge40NZUQRuWZ0gI9/pwyZ9N++saXfgX3LtrqJqRBp/fKMxs5DT/a5/CM/nHTcQd7oR9D
	 zfbC0b7nET9Qj+K2Rf0KiwAtrx2q3dPNSd+QBid0LFomXat2qQ8nZYSrIKvWCxBiY2iPM
	 fVATJaCX5CBHCZflaKLkelRJqueCL+Be9o91vGTQDmv7TFJdKJUF/7TPGJgc4LNHFooay
	 KHyFEvt6Oe9IwFXTTKR02FClHVWhPNVXzWJOjgnhoMZpLYUUZLVaUlInlLFuBDrWNoVy7
	 U2sgTA6PzM1Wfo64GMAhhpaeZ7r9I1DnaairdKdJql+4Zoiz/pvP0GZTox6XZRjZxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653766;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uS4FF8Bd4srYb3jKhXIwBYvQTjHTpZUU99yenudcUTw=;
	b=FddK3hblKXBcL+FZbeh7JRSOdKJSRSIdLB5Hk0+S/Tf0qnoOsQ24BtOwOSX780MbcaW8
	 DvIUUGYDmAdJyUzreiK6+ElWIaYDrHN6uMEugZ2Yuygch0k6AYYWzmFPc6i61pSsioX2N
	 9a6Y91tfCTCqsQAkKUgsp6KdRN4pKdUzwm5UTkKH7XZ4QUq2S6j30av7vppbVDBavpLOb
	 S0MiFbdLtWlqN7stHq2AYSWVwkpt5beimZkdt3ZjMVFgxG9Are8IcD/wONwVA0VoPOOYE
	 qbBS/qTvkLmZ6KrTXguOH+Y/xcF5inrRJiwSS3FpfBppn191F7HFDNvH6hhagTgHK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ux9tmQkh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCAD8606A336
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 14:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCAD8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ux9tmQkh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 61D0F1476;
	Mon,  7 Dec 2026 06:29:21 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 28E043F7B4;
	Mon,  7 Dec 2026 06:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796653764; bh=lTmUXDkyIB58qK1b9QMeuTvDeye7FS/RwAK+zQUmHiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ux9tmQkhV7MSuEGxseza3qGx/bHqBPXHDLd34wGWxzFuUbGSt+n5a6HNqDaC5Gzo/
	 qEmJPjPKttixwxXdjBvll32M+G02MNVGx9yo+HHnHafyetfE+0AJ55cfTtQrs/wBQ9
	 IU9JJogTtiFtYG0rvC+Q+QoZedmRM8zgB2ubUlMQ=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 2/3] KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
Date: Mon,  7 Dec 2026 14:28:50 +0000
Message-Id: <20261207142851.3709151-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207142851.3709151-1-justin.he@arm.com>
References: <20261207142851.3709151-1-justin.he@arm.com>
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

KVM_PRE_FAULT_MEMORY calls vcpu_load() before the first KVM_RUN, while
arm64 only initialises sysreg_masks, trap configuration, vncr_tlb,
nested vGIC state, timers and PMU on the first KVM_RUN.

Running vcpu_load() before then reads unsanitised guest sysregs and
touches uninitialised nested state, allowing userspace with
ID_AA64MMFR4_EL1.NV_frac=0 and HCR_EL2.NV=1 at EL1 to queue
KVM_REQ_MAP_L1_VNCR_EL2 and trigger a NULL vncr_tlb dereference in
kvm_map_l1_vncr() on the first KVM_RUN.

Call kvm_vcpu_first_run_init() from kvm_arch_pre_fault_allowed() before
vcpu_load(), matching KVM_RUN's init-before-load order. Keep the
!kvm_vcpu_initialized() check ahead of an early signal_pending() check
so that an immediate -EINTR does not finalise the VM, and document the
behaviour in Documentation/virt/kvm/api.rst.

Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
Signed-off-by: Jia He <justin.he@arm.com>
---
 Documentation/virt/kvm/api.rst | 7 ++++++-
 arch/arm64/kvm/mmu.c           | 4 +++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index 6cb904943722..7c8f32dabc7b 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -6578,7 +6578,12 @@ Accessed, and for s390 it is not applicable.
 
 On arm64, a GPA is interpreted as an IPA, and never interpreted as the IPA
 of a nested guest. Pre-faulting only populates canonical stage-2 page
-tables.
+tables. It also performs the one-time VM and vCPU initialisation normally
+done on the first KVM_RUN before faulting pages, so VM and vCPU
+configuration must be completed beforehand (and may already be finalised
+even if the ioctl later returns -ENOENT or -EINTR). It can therefore return
+the same errors as the first KVM_RUN, including marking the VM dead (-EIO
+on subsequent ioctls) if vGIC resource mapping fails.
 
 The feature is not supported on arm64 if the protected KVM (pKVM) feature
 is enabled.
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index a0d4981ebb99..435162c85bf9 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -3080,8 +3080,10 @@ int kvm_arch_pre_fault_allowed(struct kvm_vcpu *vcpu)
 		return -EOPNOTSUPP;
 	if (!kvm_vcpu_initialized(vcpu))
 		return -ENOEXEC;
+	if (signal_pending(current))
+		return -EINTR;
 
-	return 0;
+	return kvm_vcpu_first_run_init(vcpu);
 }
 
 /**
-- 
2.34.1

