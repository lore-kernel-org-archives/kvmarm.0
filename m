Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893474;
	b=KuJ2qsWWSIPe8JO5jq7qeyA8P7Ki8Bi9/GH9fiJIXLNfWRGZMLnv8xOb347jMX3BWOtr
	 YS+fZZlNqhBnLlXNwjQ50yEHOb13hQE5WMuQCuJBCWEhl3gmYBMLCkM8clGUQVUiMJrCj
	 Vl1/hO+8iichxfOCd4+N3l53ryfqhi6kAojyhhWYK/oWEB6Vx6hC8GQPu+gboFxrTswJg
	 ycFxPfEUB1ksvxhU6fNZUetjvxu7451qxfY7igJsV2HYG8CLch0X61KMG2Ayhzy+usWzo
	 UKMdVfFU6PNnAXMfC7zcxQhldOcaep9lYhicxIHxeD+nvdaqXuYEkHynsrskDPnssrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893474;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Q25aOA+Qg7OCbfmciS07cWXb700fn14mupCIbqLil8=;
	b=PlUN1IhSlCWgdemZs86EP+eHJGl2Nt9CQ7Fe/c55MjZbLUkENbkue58xYPOuJZrKUp3w
	 kKIuaO8grVyA4gzPT7T/i9c309qV+2OGW1Q5s7ipnPfv6DB6c8zE6NlcrgvoNPMZm28hd
	 K6ZKxXyeGRHUUCbCSdjTEiRK9kusMWoKnOcqjvpe6tI944eMBwehecTDdgi+PZUP2r55R
	 vpNyMdxCMOGqfq56IJYKrgaWpG6OuDMm4VNNtBTtd7WqjN7lVe89YdgGhjs94RvZtcEpi
	 PxgQPRrS4jIIoo5T86112iSA4dM+LZuasBrYS7/wAWXraAc5lFTRhEYD690Nf0paMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0NKbeqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C769606A31A;
	Thu, 10 Dec 2026 09:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0NKbeqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB03B1F0092B;
	Thu, 10 Dec 2026 09:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893473;
	bh=6Q25aOA+Qg7OCbfmciS07cWXb700fn14mupCIbqLil8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i0NKbeqw0EqRa7smo9SWXs4XlqCICLIjPOtwYmMAgiKpUwCZoWEKEIQlYx1kScFYP
	 inmrMqdHU5zJxCSkKQeqJGfsdZCWqONPnFjqNir+zbjAkBXR/0feYXB20U69pQtCbo
	 LU1ZjovRjfLYpDg+h+cDEUl7yqtZbjqnfxLaPKzOrSnkEIkreDqNtRkzipirRDn2Yt
	 K4PUBWF0/hevphOrTYaqMgtriek7gjC6DZaL88JcFvaWYIGtryTV1/DNyGxAh06qkl
	 TPsUiLwD2M+t+uEyySfh/bS+nFePCf7pTp5ReW7Mc5x0sKVD7IwEQnLNqE31Fbd4ET
	 vzAKqvux1NkOg==
Message-ID: <sashiko-outbox-260613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/18] KVM: arm64: selftests: Add pkvm_sve
 vector-length test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210083513.2257593-18-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-18-fuad.tabba@linux.dev>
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
Date: Thu, 10 Dec 2026 09:04:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: selftests: fill_sve_in() leaves upper FFR zero
  when VL > 32 bytes
- [Low] KVM: arm64: selftests: guest_sve_vl() relies on SVE regs across
  GUEST_SYNC()
- [Low] KVM: arm64: selftests: pkvm_sve uses internal __sve_vl_from_vq()
  UAPI macro
--

commit 09c27281286c96b86daa3e0ba9e38f6b3f2e0665
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Add pkvm_sve vector-length test

This commit adds the pkvm_sve selftest to check that a protected guest sees
each KVM-supported SVE vector length, preserves SVE register state across
exits and host CPU migrations, and leaves the host thread's vector length
unchanged after KVM_RUN.

> diff --git a/tools/testing/selftests/kvm/arm64/pkvm_sve.c b/tools/testing=
/selftests/kvm/arm64/pkvm_sve.c
> new file mode 100644
> index 0000000000000..ca41033ce4d31
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/pkvm_sve.c
> @@ -0,0 +1,325 @@

[ ... ]

> +/* The architecture's largest VL (2048 bits), in bytes. */
> +#define VL_ARCH_MAX	__sve_vl_from_vq(16)

[Severity: Low]
Should this include asm/sigcontext.h and use the public sve_vl_from_vq()
macro instead of __sve_vl_from_vq() (here and in test_vl() and
test_migrate())?

arch/arm64/include/uapi/asm/sve_context.h marks its definitions for use
by other UAPI headers only, whereas asm/sigcontext.h exports
sve_vl_from_vq() for userspace callers.

[ ... ]

> +static void guest_sve_vl(void)
> +{
> +	u64 p_ok, np_ok, ffr_ok;
> +
> +	pkvm_guest_init();
> +	GUEST_ASSERT_EQ(guest_enable_sve(), guest_expected_vl);
> +
> +	asm volatile(".arch_extension sve\n"
> +		     "ptrue	p0.b\n"		/* all-true, spans the VL */
> +		     "pfalse	p4.b\n"
> +		     "setffr\n"
> +		     ::: "p0", "p4", "memory");
> +
> +	/* EL2 saves the guest's SVE state at the exit and restores it at its n=
ext SVE use. */
> +	GUEST_SYNC(0);
> +
> +	asm volatile(".arch_extension sve\n"
> +		     "cntp	%[p], p0, p0.b\n"	/* =3D=3D VL bytes if the all-true mask h=
eld */
> +		     "cntp	%[np], p0, p4.b\n"	/* =3D=3D 0 if the all-false mask held */
> +		     "rdffr	p1.b\n"
> +		     "cntp	%[f], p0, p1.b\n"	/* =3D=3D VL bytes if FFR held */
> +		     : [p] "=3Dr"(p_ok), [np] "=3Dr"(np_ok), [f] "=3Dr"(ffr_ok)
> +		     :: "p0", "p1");

[Severity: Low]
Can GUEST_SYNC(0) clobber p0, p4, or FFR between the two asm blocks when
the selftest is built with SVE code generation enabled?

Under AAPCS64, SVE predicate registers and FFR are caller-saved across C
calls.  GUEST_SYNC(0) calls ucall() -> ucall_alloc() -> memset(), and
Makefile.kvm builds with -O2 and EXTRA_CFLAGS without disabling SVE.

With an SVE-enabled toolchain (such as armv9-a or -march=3Dnative),
auto-vectorization of memset() can overwrite p0 before the second asm
block runs and cause spurious assertion failures.  Using an MMIO store
inside a single asm block, as guest_sve_migrate() does, avoids this.

Also, the second asm block lists p0 as a clobber even though it only
reads p0 and writes p1.

[ ... ]

> +/* A predicate is VL / 8 bytes. */
> +static void fill_sve_in(int iter, u64 vl)
> +{
> +	u64 *z =3D (u64 *)z_in, *p =3D (u64 *)p_in;
> +	int i;
> +
> +	/* Different in every word and on every exit. */
> +	for (i =3D 0; i < 32 * vl / sizeof(u64); i++)
> +		z[i] =3D 0x0101010101010101UL * (i + 1) ^ (u64)iter << 40;
> +	for (i =3D 0; i < 16 * vl / 8 / sizeof(u64); i++)
> +		p[i] =3D ~z[i];
> +
> +	/* WRFFR requires a run of active elements from the first, or FFR is UN=
PREDICTABLE. */
> +	memset(ffr_in, 0, sizeof(ffr_in));
> +	for (i =3D 0; i <=3D iter % vl; i++)
> +		ffr_in[i / 8] |=3D BIT(i % 8);
> +}

[Severity: Medium]
Does fill_sve_in() leave the upper bytes of ffr_in permanently zero
whenever vl exceeds 32 bytes?

guest_sve_migrate() loops iter from 0 to NR_MIGRATIONS - 1 (31), so
iter % vl never exceeds 31 and ffr_in[4 .. vl / 8 - 1] stay zero on
every migration at 512-bit, 1024-bit, or 2048-bit SVE vector lengths.

Because check_sve_out() then only compares those upper bytes against
zero, EL2 truncating or zeroing upper FFR state across host CPU
migrations would pass silently.  Scaling the active bit run across the
full vl within NR_MIGRATIONS iterations would cover all of FFR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210083513.2257=
593-1-fuad.tabba@linux.dev?part=3D17
