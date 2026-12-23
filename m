Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998893;
	b=nqTaNzRY09eAK3RcjNJydMRF6hXhKKfj2E0e5xM9jDTIhTZq7aprFhqpGAaYVu1fdQ4E
	 NzZtrCssxQQ/37P/eXzr4l+JSpPM1eVJSikrJA+2GlJCamWxuCyHC0NGJQS49zTTfyqUw
	 jWJpV7hgG6CtZRYwbnqXGn03XGVHHe9nF4WE5m96V67FqSe7Petwdgwmyooln06j3ybxU
	 VvuNcD+F4BO3xZhzGivspp4z7L9PFLK7pJ9kEsompfU0+6Xdoi8n4Bh2X+H0YtANVwOxf
	 ZhFbZhgZkXDYShqAtg5hbgXiTRmhT8JyurNIKoAXxNlNaureqWGXFwvjEccaL9neifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qs8KVAhKQjyTYX4VqPvKbyo0UxdM7t0AmaPYiF6XAk4=;
	b=gNAULA3onZFF7/CxJEjZVAw0beSNaeR8O5FEdDMTK7T+1j8vZ5VBcAlFhpRzPuj0BpGP
	 MUUme6s7wUMqqy/O9b7RyDxzS85lfAKqGLz4GUKb9lxEQnipEBq72Nx1zh9quzUODXefN
	 0cBu1ZjH8WEbu2oaEYjEuPspTrZDd4QFHpjQ0lL1kpRJJI7SujQMLVCwLb8cf9V4dT9NQ
	 YMvuIbarWqxeLjz2QYzlSvyzeRd6qd1o8eK6UvCAgotZ0qiGIDQ+ehlgIT4h+5NsKsrGF
	 MxZeNYeFsGEHs29f3itvmsgXIq6QBba911/Imq70yHqgU5rXEF4zGeOdszqHQtfTcLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8jv4u22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C67606A31A;
	Wed, 23 Dec 2026 04:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8jv4u22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C18B1F000D9;
	Wed, 23 Dec 2026 04:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998892;
	bh=qs8KVAhKQjyTYX4VqPvKbyo0UxdM7t0AmaPYiF6XAk4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8jv4u22bOLWaYnKVB0MRMh9Pd1UhbDltWjTo2ca34NlKFrkm4Fu34GFrZkpIPgbO
	 k5At+YDqFtyJXq/zVEevfn0UNZheKy5ubI1QQcpZLfXiCZ4MIU1GXvCckcQctlzBDD
	 D97zE6+dewQ1wyTQ2Jl8tbF+ghnEWuCkD1iQdv9gQr3TD2rmGtiKyO3WLuTKdNc0wF
	 pNl99CD6nx8I5j3ZRR1232DMi+0Ms6OwVhdGSUW+xBDCie0C9VIvXgThZCPywf9W+U
	 uDUBnwia7R9lQhBTp4qESdcJnvsl1MHLgC4wboaOX5bHACaYupIlHbvSPfVMVU+tdi
	 awSstgSpMmqYw==
Message-ID: <sashiko-outbox-285446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 26/86] KVM: arm64: pvm: Emulate EL1 translation
 registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-27-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-27-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:08:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: pvm: can TCR_EL1 trap as EC_SYS64 into
  handle_ampere1_tcr()?
--

commit 77e6d3bd6629e36d1ef4b7f50dffadfb52d183b6
Author: Xiaodong Xie <xiexiaodong16@huawei.com>

KVM: arm64: pvm: Emulate EL1 translation registers

This commit adds PVM emulation for TTBR0_EL1, TTBR1_EL1, TCR_EL1 and
MAIR_EL1, masks TCR_EL1.DS, HPD0 and HPD1 in PVM mode, and hides
TCR2_EL1 from userspace.

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index aaa8ba0000568..a2467bc59760a 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c

[ ... ]

> @@ -3573,9 +3595,12 @@ static const struct sys_reg_desc sys_reg_descs[] =
=3D {
>  	{ SYS_DESC(SYS_TRFCR_EL1), undef_access },
>  	{ SYS_DESC(SYS_SMPRI_EL1), undef_access },
>  	{ SYS_DESC(SYS_SMCR_EL1), undef_access },
> -	{ SYS_DESC(SYS_TTBR0_EL1), access_vm_reg, reset_unknown, TTBR0_EL1 },
> -	{ SYS_DESC(SYS_TTBR1_EL1), access_vm_reg, reset_unknown, TTBR1_EL1 },
> -	{ SYS_DESC(SYS_TCR_EL1), access_vm_reg, reset_val, TCR_EL1, 0 },
> +	{ SYS_DESC(SYS_TTBR0_EL1), access_vm_reg, reset_unknown, TTBR0_EL1,
> +	  .pvm_access =3D access_rw },
> +	{ SYS_DESC(SYS_TTBR1_EL1), access_vm_reg, reset_unknown, TTBR1_EL1,
> +	  .pvm_access =3D access_rw },
> +	{ SYS_DESC(SYS_TCR_EL1), access_vm_reg, reset_val, TCR_EL1, 0,
> +	  .set_user =3D set_tcr, .pvm_access =3D pvm_access_tcr },

[Severity: Low]
Can an EL0 access to TCR_EL1 ever trap to EL1 with ESR_ELx_EC_SYS64
instead of ESR_ELx_EC_UNKNOWN on AmpereOne/Ampere1A CPUs?  This rests
on an architecture detail this review could not confirm.

If it can, ARM64_WORKAROUND_AMPERE_AC03_CPU_38 is enabled by MIDR
without checking is_hyp_mode_available(), and kvm_hyp_handle_sysreg()
calls handle_ampere1_tcr() without a !is_pvm_mode() guard.

In vhe/switch.c, write_sysreg_el1(val, SYS_TCR) in handle_ampere1_tcr()
expands to write_sysreg_s(val, SYS_TCR_EL12), which is invalid at EL1
and would crash the host kernel instead of reaching pvm_access_tcr().
Guarding handle_ampere1_tcr() with !is_pvm_mode() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D26
