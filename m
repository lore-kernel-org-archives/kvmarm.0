Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001229;
	b=V8Hatx5Y7bVm9TqfWCRyx+z4YpbVMPEJ4kfdM4nAWdhXrxQmfXrkvqwDxMFg4+qYDvqE
	 XZiWtlJp5cAhHpC8qY7iDNhSyPqWnIrON9tQN6SMigaDdE/BAOD8efmUQkgpH58sxS19U
	 VhNgK4vStb4NhqbUNwolMqEIQxCtyC/oujkJqmaUtUlPsR7+3/atdlYWmj/TI3G4zTdr0
	 dX6cGeSXTwkukGgD2ku4gzgRKmb1eu5NfstClgVClbgoR51e3rdBNt27a+R0fvAaD5GAS
	 trj/gdkO4LO4UYvSHwvynteVdEA4KuHXoGoiUVgrwvu4CMYLIKYotBB4vPsTrsNc3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aWNTQI4upxuaHAhe3r9sZe1Sm94w4GFocSsnmFHPoxE=;
	b=BMg4L9XnoESUrD5GzQFJ2pJYz61Olk+rMCM3pmZ31Syw/MpozmI5X4JWvCokKz0uOVdT
	 OhCzLk/1R7kzE3w8fg2R8yuo+Zc4mXfKaVHCz0fxQsSFhhoTwwJYY9wYWlrR+3OmCB29b
	 y/yRAczFRsrDUcIeHTXDTgIucFqI7da6U8VVNpULVGL1NP55j63psoeCdo1G4VHj15Oxj
	 xLDKFX2R4XZ4hsu83hCXauFhfhXljT65aqpsGGDFYmqtU2e7qTs9E+uh1VBPfZjTU5Ekz
	 PLIpOndzIKNTgYHB9JJIX9KYXUjfKWtzPStKrn+mFSZFQtk/nMMsGIvYqlJhLx72edg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R17BlUrZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C858606A31A;
	Wed, 23 Dec 2026 04:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R17BlUrZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E25D1F000D9;
	Wed, 23 Dec 2026 04:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001228;
	bh=aWNTQI4upxuaHAhe3r9sZe1Sm94w4GFocSsnmFHPoxE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R17BlUrZE07fRruWUgdLLmqSqgUxTYqKq/IWeEFy9ufd1qa1duusSCxBZ38xXdxid
	 dZXH4sHl8vDWnzRROFfLQ7eMy36WdgkG9k5sef/HWeyK7rl3tXCzfyUyhYtCH0Vn6F
	 HutEIkG5mIiG5dc3fyc4qdCnlaIofSgnu7SSdh4mqCxewAEePw2PCOn5kWvmiRDniG
	 jUEk4/mSRyzskz215YOrqxUsZqN+RyiVW+8J14qXneG2g2AaKlCyqBDpQXFEtsV/T0
	 pp1/OMTibScrl+0JqbGzR5012ewNeW7aIcUfbYuVSb+/P4OcD6GJBpPnN9SZNHhXM9
	 ffpjYXT2vPciQ==
Message-ID: <sashiko-outbox-285528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 69/86] KVM: arm64: pvm: Handle common sysreg traps
 in the vCPU run loop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-70-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-70-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:47:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: pvm: instrumentable insn.c calls in
  kvm_pvm_try_fast_sysreg()
--

commit 19ead4ba4ccf6cad69273fed7ccf22f9b0ca6bc5
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Handle common sysreg traps in the vCPU run loop

This commit emulates common PVM guest kernel system-register traps
(CurrentEL, SP_EL0, TPIDRRO_EL0, and the EL1 exception and thread ID
registers) directly in the hyp exit fast path instead of exiting to the
host.

> diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp=
/include/hyp/switch.h
> index af56ea5eeb28f..d6983ce60a79c 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/switch.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/switch.h

[ ... ]

> @@ -1132,6 +1133,96 @@ static __always_inline int kvm_pvm_guest_insn_read=
(u32 *insnp)
>  	return 0;
>  }
> =20
> +/*
> + * A PVM guest kernel runs at physical EL0, so the privileged system-reg=
ister
> + * accesses it performs on every exception entry and exit trap as EC=3DU=
NKNOWN.
> + * They are plain reads and writes with no side effects, yet each one wo=
uld
> + * otherwise exit to the host for a full system-register table walk.  Un=
der a
> + * timer-tick workload these are the hottest trapped instructions, and t=
he
> + * exits alone can keep a vCPU from making progress, to the point where =
the
> + * guest never reports a quiescent state and RCU stalls.  Emulate them i=
n the
> + * hypervisor and resume the guest instead.
> + *
> + * Advance the PC here because fixup_guest_exit() resumes the guest
> + * without processing the pending PC increment from kvm_incr_pc().
> + */
> +static bool kvm_pvm_try_fast_sysreg(struct kvm_vcpu *vcpu, u32 insn)
> +{
> +	bool is_read =3D aarch64_insn_is_mrs(insn);
> +	enum vcpu_sysreg reg;
> +	u32 sysreg, rt;
> +
> +	if (!is_read && !aarch64_insn_is_msr_reg(insn))
> +		return false;
> +
> +	/* Decode the accessed system register from the instruction. */
> +	sysreg =3D (u32)aarch64_insn_decode_immediate(AARCH64_INSN_IMM_16,
> +						    insn) << 5;
> +	rt =3D aarch64_insn_decode_register(AARCH64_INSN_REGTYPE_RT, insn);

[Severity: Medium]
Can calling aarch64_insn_decode_immediate() and
aarch64_insn_decode_register() here panic the host when kprobes or
ftrace are active?

kvm_pvm_try_fast_sysreg() runs via kvm_arm_vcpu_enter_exit() ->
__kvm_vcpu_run_vhe() -> fixup_guest_exit() -> kvm_hyp_handle_unknown()
inside the noinstr RCU extended quiescent state while VBAR_EL1 is
__pvm_hyp_vector and the PVM shadow stage-1 is active.

Neither arch/arm64/lib/insn.c helper is notrace, noinstr, or __kprobes,
and kvm_pvm_try_fast_sysreg() is neither inline nor NOKPROBE_SYMBOL.  A
kprobe on any of them traps to pvm_host_sync ->
kvm_unexpected_el2_exception() and panics via hyp_panic().

Tracing arch/arm64/lib/insn.c with ftrace or BPF also runs callbacks in
the noinstr RCU extended quiescent state.  Making
kvm_pvm_try_fast_sysreg() static __always_inline and decoding the sysreg
and Rt fields directly from insn would avoid the instrumentable calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D69
