Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998373;
	b=l28Eyzcu/M6W2Hzh+qoCK1rtUyNvr0nOX+KA9xKHxt6RjrYkaMBrREVu8OLCSt7sRLc6
	 1iCrFA9qrI9VTqFvXrGF4RS4N9LmhWUbua++p97smxruydPvVQvSfyRHCwU8+fUEb17Yf
	 hP4Wxj2oKc1ciw+H3BVNj6z/Yfwu5c87NA9zFdcwpaosPzLp5jTogTacZGE0uY3f9m1bf
	 SuBYn9qRp3Lu8usSskVlJ30wjjRQIlpc5rl8ZuImbVgMWaV1jRJNSFha3L27KGGy4jiwz
	 /41ynMgnpvZy6u8sOkjq31vV51VEWkOW3vbs+h0Qs+eNYw4JFI6O1u4Sfxlu+0k0Ciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LoTwQ0ud2EFaOegJm4A/WeFUd61yDianCgAcWMyFjaY=;
	b=A8DLZHe3ov7VhYOB2mjdQFA2bpxuryVmD2/aoGsE3zjOkCp+ZykF8obq68JvteJoxa93
	 EVR4LZY0gFD8j6ntUFxRSajIhTGdXXa8RoxTG7W0/5lwx/p2Id9I4GxdkGX4wa8YbGQrl
	 pvroT0C3vdvilidks1WIQ65iAc+wxGVzngLGDK13txZa6dKcrC9/LRuuH2nWlg19so+Si
	 SO0vGHHlT3meaO+wRi02smQ837F/fE1xQX9sNpv61MuIWSk56NSiOpsz81UVYWS+nZe0Z
	 ywIEca7ACJkktW2tqnJmlnu65yN3KeUrlYW8E2/660wdzkkk6f5FHGUIeXmjvgepyNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5sm9llS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDC7606A31A;
	Wed, 23 Dec 2026 03:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5sm9llS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C941F000D9;
	Wed, 23 Dec 2026 03:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998372;
	bh=LoTwQ0ud2EFaOegJm4A/WeFUd61yDianCgAcWMyFjaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H5sm9llSCs4V9EF4PCk9axEwOaiAeYn1IUdSdHpILsravwN7cuDk8NpQS0tiOuKoJ
	 gt26OKZVwWs+AN8/VFVwDBaGmVNV4KsgLs5/AkqhINWrnfG/tSmYctfLgfjFz0V+iS
	 MdTb42xYXvvYrBAjzNn/mD+q3pCRFBaQ5KeByPXl5CRBq76w/cB9tXIJZ3QZPisRV0
	 tUKe1GMc7Zf6zbEK6zaRIQDNBzkFJ7jFGIqUtgKEgr7xfG5B1ChyvnQtDjJrg4McWL
	 ijXhD6vVWLjChklIb/zu/orXN+GJ9rCtqqa9V7prIbwu3CvC8oK3srcJ9fgTtvROZK
	 wAPjI7vEQ++Vg==
Message-ID: <sashiko-outbox-285429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 04/86] KVM: arm64: pvm: Define EL1 exception vectors
 for guest exits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-5-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-5-jiangkunkun@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:59:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: pvm: EL1 host exception vectors do not
  save/restore x18
--

commit 1f7eb8c3c0e967daf9efa7a99ab7986184de4373
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Define EL1 exception vectors for guest exits

This patch adds EL1 exception vectors and Spectre mitigation trampolines
for PVM guest exits, and wires them into KVM's vector slot setup.

> diff --git a/arch/arm64/kvm/hyp/pvm-entry.S b/arch/arm64/kvm/hyp/pvm-entr=
y.S
> new file mode 100644
> index 0000000000000..6a89539bee5ba
> --- /dev/null
> +++ b/arch/arm64/kvm/hyp/pvm-entry.S
> @@ -0,0 +1,182 @@

[ ... ]

> +.macro pvm_save_caller_saved_regs
> +	/* x0 and x1 were saved in the vector entry. */
> +	stp	x2, x3,   [sp, #-16]!
> +	stp	x4, x5,   [sp, #-16]!
> +	stp	x6, x7,   [sp, #-16]!
> +	stp	x8, x9,   [sp, #-16]!
> +	stp	x10, x11, [sp, #-16]!
> +	stp	x12, x13, [sp, #-16]!
> +	stp	x14, x15, [sp, #-16]!
> +	stp	x16, x17, [sp, #-16]!
> +.endm
> +
> +.macro pvm_restore_caller_saved_regs
> +	ldp	x16, x17, [sp], #16
> +	ldp	x14, x15, [sp], #16
> +	ldp	x12, x13, [sp], #16
> +	ldp	x10, x11, [sp], #16
> +	ldp	x8, x9,   [sp], #16
> +	ldp	x6, x7,   [sp], #16
> +	ldp	x4, x5,   [sp], #16
> +	ldp	x2, x3,   [sp], #16
> +	ldp	x0, x1,   [sp], #16
> +.endm
> +
> +pvm_host_sync:
> +	/* Check for illegal exception return. */
> +	mrs	x0, spsr_el1
> +	tbnz	x0, #20, 1f
> +
> +	pvm_save_caller_saved_regs
> +	stp	x29, x30, [sp, #-16]!
> +	bl	kvm_unexpected_el2_exception
> +	ldp	x29, x30, [sp], #16
> +	pvm_restore_caller_saved_regs
> +	eret
> +	sb
> +
> +1:
> +	get_vcpu_ptr	x1, x0
> +	mov	x0, #ARM_EXCEPTION_IL
> +	b	__pvm_guest_exit
> +NOKPROBE(pvm_host_sync)
> +
> +pvm_host_error:
> +	pvm_save_caller_saved_regs
> +	stp	x29, x30, [sp, #-16]!
> +	bl	kvm_unexpected_el2_exception
> +	ldp	x29, x30, [sp], #16
> +	pvm_restore_caller_saved_regs
> +	eret
> +	sb
> +NOKPROBE(pvm_host_error)

[Severity: Medium]
Can pvm_host_sync and pvm_host_error clobber x18 across an exception fixup?

pvm_save_caller_saved_regs saves x2-x17 (with x0-x1 pushed by pvm_vect and
x29-x30 at the call site), omitting x18 across the C call.  When
CONFIG_SHADOW_CALL_STACK is disabled, -ffixed-x18 is not passed, so
kvm_unexpected_el2_exception() or its ftrace/sanitizer hooks may clobber x1=
8.

Later in this series, commit "KVM: arm64: pvm: Fetch guest instructions on
UNKNOWN exceptions" runs __pvm_load_insn() with __KVM_EXTABLE from C code
while PVM vectors are active.  If a faulting fetch occurs with a live value
such as vcpu in x18, eret returns with x18 corrupted and can crash the host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D4
