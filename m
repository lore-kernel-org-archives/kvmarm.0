Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049891;
	b=YCnDWi1koUKWBq6ldJHWrWTylGTYMi1KvX4uOFc5g4WR5zCUPcY3o0YkpPa2x2O4S21M
	 xaLkK2ciXnLu71Jn31r3rJWQp/G1a0bTowlQOf9M5U1e34KC76aDT7awXr27lFB/HF9FP
	 U9dRGo9fn9TcUeYYMKDGjiVnySjXhQxe8Y7DyvF3eQgjEZM9NcK9F0wFpBCPS4nPiRoST
	 c95JW5ULF/R4IImMqCimBLBhg9hv+85ilshuDnosHi6FVVflls7ERttk0dYy+PDyNPFin
	 rG8A6CyP4YRRs39/8U1BhviNiQnFkGLVQCFx9DUjUy9j5ibuOjR51eE00S8D4KOwPSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049891;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=biSxu4ULM/t49ga1muS9dZcPIKSx6yOVTzXVj2wApv4=;
	b=FnJuy91LvyqMpZxvKzaWLEFuF6nwqccN1Z/2CDb3JO79kM9Lc5QHxOS5ElJvp07TGz0Y
	 eSU1IyCCv5ZexWFcYuG8jjoM7WjxPIvNVUIFbpKuqo8XF4cLCG+mu5ekzYA937Qu/dnq4
	 bc8R4QXdFgywmumb1OSJVD81Fau7QrElHygEOW08R8i3d7wI+C7Reum4QdPLbM62J2bwx
	 JNRTQNQ1KkXBGQOtPOj3RlKFy4RVdkkxAfICumLPROvacNFIno37mFSmrHXd+royIV0HB
	 tqsn6rM/fwzC8SYbqefg6mGluPRgv6VEdRwpuBNIW1HWnmBX/UKsGH2SPUy7FjziqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vPl2bUQ1;
	arc=none smtp.remote-ip=91.218.175.171
Received: from mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E595A606A333
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 14:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E595A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vPl2bUQ1
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ieYUncoazgYkbmTajp+gQDXx732LHVBBFKdfYc9QhsM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049889; v=1; x=1796654689;
 b=vPl2bUQ1cPjqdfgROz+3F0y4m9IGPbq/BTk1znLyvMI3WXjXpho2PiPeVmcBGCnQ7avQ8Tc6
 pD1qRJ+WAIHsMqvjU8ItYeH02td3GckZlcVa2MPakBzkW4ImZaukbSeF4Dzd9wPeV+4xOz/OReG
 skb7dLoV+vOrvHOw8JPNdNDY=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 94f124df1e84f11b;
	Mon, 30 Nov 2026 14:44:48 +0000
X-Mizu-Trace-ID: 94f124df1e84f11b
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
Subject: [PATCH 2/3] KVM: arm64: Reject KVM_RUN on a vCPU that's no longer initialized
Date: Mon, 30 Nov 2026 14:44:37 +0000
Message-ID: <20261130144438.3176276-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130144438.3176276-1-fuad.tabba@linux.dev>
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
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

KVM_RUN returns -ENOEXEC on a vCPU that isn't initialized. The check was
there in kvm_arch_vcpu_ioctl_run() until commit b5aa368abfbf4 ("KVM: arm64:
Merge kvm_arch_vcpu_run_pid_change() and kvm_vcpu_first_run_init()")
moved it to kvm_arch_vcpu_run_pid_change(), which is called only when
the thread issuing KVM_RUN changes. However, KVM clears VCPU_INITIALIZED
on a vCPU that enters a disallowed AArch32 mode, and still runs it on
the next KVM_RUN from the same thread.

Restore the check in kvm_arch_vcpu_ioctl_run(). Keep the one in
kvm_arch_vcpu_run_pid_change(), which also prepares a vCPU for its
first run.

Fixes: b5aa368abfbf4 ("KVM: arm64: Merge kvm_arch_vcpu_run_pid_change() and kvm_vcpu_first_run_init()")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/arm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index cfaaadd97233f..6c2d3811f2814 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1417,6 +1417,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 	struct kvm_run *run = vcpu->run;
 	int ret;
 
+	if (unlikely(!kvm_vcpu_initialized(vcpu)))
+		return -ENOEXEC;
+
 	if (run->exit_reason == KVM_EXIT_MMIO) {
 		ret = kvm_handle_mmio_return(vcpu);
 		if (ret <= 0)
-- 
2.47.3

