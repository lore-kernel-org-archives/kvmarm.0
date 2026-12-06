Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566691;
	b=jDbpcUdVRmSGoULiGozYQFvd6eCJf6yQpF9c/1oWWFvcWCeczhcUOrBl6J1HC0LTNqad
	 J1lpC3gaSJ9Rl/hsjHebG0C7AYVcrVjB7PRfdKjA9clyWkpixyhld6b1UFGGTwOuxwF/n
	 V3VX/v9/gTRnee1jRjGVsmOW/wsQRmJYseGfY4K14XSu5AynGvgKBYcSBO8u53MoIPPFo
	 QDg4cVYONHRk+KhUz7+zX/1cunTU6PUvJBnFM2e8bwt47R6mzP2oGd59AYBPSD33yiiKA
	 H8vGYpVgYrRg+oCCJIvzQKIVdyOO2Gs+PucfzdKGFXQFwyS8MZg2zTmLvhEBjxvoHhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566691;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8WSbhcnKbYRmj1ufS53m9yHIx/ryxM6w5MnXil91R0U=;
	b=iY8m1s4207omblKkGEir3DIX+Ftse7B/70hB7QU8vfYDj+70v2YOXjGOAywacb7LqKvu
	 plqxVsmep7GUiwgVYxlpJaGbdXsw6ayKWhFODP9jo3NY4vM9j+wbcRLvVVV2DWTmEKBre
	 0CGb456uMD+dEGoneoZKdYI9623+SmiLEIEd35NOthyywfIfcGv/jsKGwnOx03NLUaHWm
	 CQXOy7wC3g9JxRXjbZQMDhP9yZh1WO7t5Hcscxhj/yFl4LGq7O7dJGoAg5cJgywV7wRQj
	 6X1J6JdFr/v3uL4BZqC9ZmQh1QwLU3HjTdPxi1b36pOVA3kzEmwP2DSohLITpFDG+oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZSSTdeOd;
	arc=none smtp.remote-ip=95.215.58.121
Received: from mta1.migadu.com (out-121.mta1.migadu.com [95.215.58.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3214606A31F
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 14:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3214606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZSSTdeOd
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=IOFx2xOrO5QC3gt/cI/MmCSdcDX0gn/kmX6ZpHvpn5M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796566687; v=1; x=1797171487;
 b=ZSSTdeOdRWTQy/Tp8Ob6YF4ZRBmGOx8Gyc6PatOXpzudJyXhi+Elnp8bOcllNjBDDK5QOUF6
 54HgQgcYpc4cSulCvABlHzVvbk4AcUwUEM5Kw3WNI/h8MRf4OovgoAWl9K2CzRBAqBHh22GzCUD
 PnKKe4CtDkXQNmZsGO+OCZZg=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0221ef282658f637;
	Sun, 06 Dec 2026 14:18:06 +0000
X-Mizu-Trace-ID: 0221ef282658f637
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Xuheng Li <xuheng@cs.columbia.edu>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: pkvm: Roll back only the caller's own CPU_ON
Date: Sun,  6 Dec 2026 14:18:01 +0000
Message-ID: <20261206141801.1947386-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204-pkvm-cpu-on-rollback-v1-1-958da5cb7337@cs.columbia.edu>
References: <20261204-pkvm-cpu-on-rollback-v1-1-958da5cb7337@cs.columbia.edu>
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

Hi Xuheng,

On Fri, 04 Dec 2026 20:08:27 +0000, Xuheng Li <xuheng@cs.columbia.edu> wrote:
> When the host answers a protected vCPU's forwarded PSCI CPU_ON with a
> failure, handle_pvm_entry_hvc64() rolls the target back by moving its
> power_state from ON_PENDING to OFF. ON_PENDING does not say whose CPU_ON
> made it so. Between the forward and the caller's next entry the target
> can run, power itself off, and be targeted by another vCPU's CPU_ON. The
> rollback then cancels that other CPU_ON:
>
>   vCPU i                  vCPU j                  target t
>   CPU_ON(t): OFF ->
>   ON_PENDING, publish;
>   the host fails it but
>   runs t anyway
>                                                   reset, ON, ..., CPU_OFF
>                           CPU_ON(t): OFF ->
>                           ON_PENDING
>   re-entry: rollback
>   ON_PENDING -> OFF
>                           publish pc/r0; SUCCESS
>
> i's caller is told INTERNAL_FAILURE although t ran its CPU_ON, and j's
> caller is told SUCCESS, but t stays OFF and never runs j's entry point.
> As the rollback leaves reset_state.reset set, the next CPU_ON of t can
> also boot it from j's pc/r0, or from a mix of j's and its own values if
> t's reset runs before that CPU_ON has written them.
>
> Only a host that fails a forwarded CPU_ON yet runs its target can set
> this up, but that is exactly the case to defend against: pKVM does not
> trust the host, and a protected guest must be able to rely on the PSCI
> results and power-on semantics that EL2 gives it, whatever the host
> does with its scheduling or its return values.
>
> Keep the protocol in power_state. An ON_PENDING value now also carries
> its caller (vcpu_idx + 1, or 0 for the first run) and a PUBLISHED bit:
> pvm_psci_vcpu_on() moves OFF to its own pending value, writes
> reset_state, and publishes with a release of the published value; the
> rollback moves only its own published value back to OFF; and
> pkvm_reset_vcpu() resets only a published ON_PENDING, with an acquire
> cmpxchg from the value it read, so the reset_state it reads is the one
> that value published. reset_state.reset is no longer used at EL2.
>
> The caller tag only fits for vcpu_idx below 2^23, so __pkvm_init_vm()
> now also rejects a VM with more than KVM_MAX_VCPUS vCPUs, which the host
> never creates. Without that bound, a host could create a VM in which two
> vCPUs share a tag.
>
> Fixes: 872383bd12e1 ("KVM: arm64: Add per-EC entry/exit state marshalling for protected guests")
> Signed-off-by: Xuheng Li <xuheng@cs.columbia.edu>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Tested on QEMU with a protected guest, with CPU hotplug and with a
test-only host change that fails CPU_ON before or after it wakes the
target:
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
[...]
> @@ -479,8 +478,9 @@ static int pkvm_vcpu_init_psci(struct pkvm_hyp_vcpu *hyp_vcpu, u32 mp_state)
>          host_vcpu = hyp_vcpu->host_vcpu;
>          reset_state->pc = READ_ONCE(*vcpu_pc(host_vcpu));
>          reset_state->r0 = READ_ONCE(vcpu_gp_regs(host_vcpu)[0]);
> -        reset_state->reset = true;
> -        hyp_vcpu->power_state = PSCI_0_2_AFFINITY_LEVEL_ON_PENDING;
> +        /* The first run: published, with no caller to roll it back. */
> +        hyp_vcpu->power_state = PSCI_0_2_AFFINITY_LEVEL_ON_PENDING |
> +                                PKVM_POWER_PUBLISHED;

nit: this assignment fits on one line.

Cheers,
/fuad
