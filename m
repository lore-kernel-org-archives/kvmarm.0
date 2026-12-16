Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442183;
	b=1bboMkG+v3hmioB1wap8YELfXMWKn38dMxcQKlO6yw4drea6kIPI1+7oYO+2B9LXZhH9
	 gbzMIuIBkpGN5oMY9hztJ9hFPIbxhY3AXOsMHav8Mx3OqLdkGxpiyoC8l1KfKI4F7jlYu
	 uWM0tYImqhKb7KNTPs+IExaAup16H5Zxo8RTLCdJD68m3KUdcd16T2/mbAHKyVRLL6kUQ
	 XHGxWZ2BbOSP19AFfT1U8ZWt+PUaJJxhayRBCMOlruVB/Qx/f0v/11zSlJ4hBIHSHBd1J
	 wav4WLnGcCGmAlIIbZ3LUYg5yDYnUbEbI+HrXU5lYNaBxPL02A2kFxST+BkYxN/wGEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442183;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BSskl/CcMZtJuP7HEhjCQ6gx/R6/FGL8A/KXCMeX6rI=;
	b=rtgYZUZTcC/FHS2GhhxqEGds841DbYoixIgBMMrI9gU3HpWJBQHFFp+xhsH/Pt7SJf/0
	 2VBRN3xnCOo6iHaKFqb6q+CE5Z3xSo3hvMta+It3Zdgg4xnIRQY6gHXhMKp6knzktigcI
	 DD7YEkB325WdMOUxOZEMnw3PxEZjv3MJZqYltnIbHLW+VEdem43j8R5nmpnN9tbHJp3DI
	 k+vkUjQLmE7LBTy8yxi/oLbMhBMw//JqAMOwyrHBB37/NQJoHPCyU0Jt+SGGCjZ1WGaIS
	 UaVUS9ISaSzTbm7lqxFU5vlGAvJASgfgoYKjrgLb7CdBCrn1YR3MCYbmIkLlEKSBQoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g6GsGTbf;
	arc=none smtp.remote-ip=95.215.58.55
Received: from mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCA7606A31D
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 17:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g6GsGTbf
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=v23fNV2yb/GkWkT2HekebqL1Y9jBLuYgZtFf1tnnCog=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797442180; v=1; x=1798046980;
 b=g6GsGTbf8nXdkVi3ljQjGXRwGAV+xcbbSDabaxQXgSndleAo7eoEHmlcHZFBqBXkKZxxBun3
 KsetrFacm2NkP9pO6TdlXRZYIbZlvz7n4PT6ADIQpZy6bLMNavYlFNMJobAva/5ZFSstYlUR+DE
 PptR8uWBGva0OctPyjhN1EtM=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ff9d32228a959ea5;
	Wed, 16 Dec 2026 17:29:40 +0000
X-Mizu-Trace-ID: ff9d32228a959ea5
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v3] KVM: arm64: Only emulate an SError's entry for vCPUs with NV
Date: Wed, 16 Dec 2026 17:29:39 +0000
Message-ID: <20261216172939.950858-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ayKmECqbs-TNEc2M@stanley.mountain>
References: <20261007080833.371899-1-fuad.tabba@linux.dev> <ayKmECqbs-TNEc2M@stanley.mountain>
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

Hi Dan,

On Wed, 16 Dec 2026 14:54:08 +0000, Dan Carpenter <dan@pereq.eu> wrote:
[...]
> This change got flagged...
>
>   For a VM without nested virtualization, with PSTATE.A set and
>   SCTLR2_EL1.NMEA set, serror_is_masked() is false. That used to
>   emulate the SError's entry; since 3bd107ed6b23 ("KVM: arm64: Only
>   emulate an SError's entry for vCPUs with NV") it goes through
>   HCR_EL2.VSE, and a virtual SError is masked by PSTATE.A alone.
>   So the guest doesn't take a non-maskable SError until it clears A.

Thanks for catching this!

[...]
> diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
[...]
> @@ -373,13 +373,16 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
[...]
> -	if (vcpu_has_nv(vcpu) && !serror_is_masked(vcpu)) {
> +	if (!serror_is_masked(vcpu) &&
> +	    (vcpu_has_nv(vcpu) || (*vcpu_cpsr(vcpu) & PSR_A_BIT))) {

FEAT_SCTLR2 isn't removed from the host's view of a protected VM, so the
VMM can set SCTLR2_EL1.NMEA in the host's copy of a protected vCPU
before the first run. PSTATE.A is set in that copy, so with your diff
KVM would emulate the entry on the host's copy again.

I think the right fix is to also emulate the entry when A and NMEA are
both set, as your diff does, but not for a protected vCPU. I'm away
until January. I'll send a fix when I'm back.

Enjoy the holidays!

Cheers,
/fuad
