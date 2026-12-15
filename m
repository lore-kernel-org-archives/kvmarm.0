Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321327;
	b=B4M2w8SZ8kPEOCAv+0BSjf1L9ft7viwllVnSBRFb7kVw3I7GsXZeukxG9/KVTKy8c19+
	 HL3LF7sTRYCSCdWNoToldOr6ZXkYQWwmOiQTgXGqHEHpaKgp2r7VGZwdlhUQzwrVMWSvo
	 WwVtlaHgdqHMdtDv9mnQwDzi4Hrfwk/Q+PuIZd82+ts8+2QT4BbTtVSZn6Ob4qM85o8et
	 vOPf+a7iKVu19iPheR6EpmTDKe4i5t1X6geGitesS18jGfiHhzTFV4WicV9Ddd3kOc9WE
	 G0oZyx50iSj/tLleD2kXgyTP1UEzkhbc7hSGvRjBRHZt0TvwOfxV7FsLjeopqEr6Maw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3dKHiQ5a7sBhxIZuUxV0fRJ3lW+Jp/5CGtHnS9zrFkU=;
	b=VDE5GbLmnbRo1OAPe26L05Ac75xi01kYlIgEiYJS0V+KH0LdQ1ZHv+JJq+H2JlOXodwe
	 euMuYuAtQECPuC8dXN8Myoz4lQPSry81bTrVPzIxVOzTJPo03bftwp1Plp/VvneQRcxUy
	 D7XAU2mOhSaJXe4Q5SZ1FndVNrfy/7D/hkeKVdU3MTtfgwHTitDr6LS67nYMWOkyR045x
	 +6UrBOu0H19DrXgq6I1lCEM+ukap1QUCt8y+K/TpBxfBAPA81oBm8Ei1LmamMWprCa008
	 l/I0DqhGjeRRsy/pvjJOO1WKDJKaEpVhaSppR39Jt09zUy73dFQstXv1pjJ9M8HZ+Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnSsNQTb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82485606A31D
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 07:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnSsNQTb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2EB61F01564;
	Tue, 15 Dec 2026 07:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321327;
	bh=3dKHiQ5a7sBhxIZuUxV0fRJ3lW+Jp/5CGtHnS9zrFkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AnSsNQTbQmq8sdcUxS++xHOZMR4zBN8F1HI1gLKYo3QrIJKPEWhLWtdckMo0QbGdU
	 KvD/o2yd+egnqsb8ybZDP37RxF/QsdQq9/n5edNC031W3kqjqMdN3E1juWnz++SWft
	 Fsg0XUL+N4CFCOtmcaRrLf0t/sh9dweOBDpTnStPslGGMInyOUotlissKdIFBGZ0O+
	 PqGuwoNIChJ8PJBqwSOSBLsASE7ThhYgLvcLazqf9SVi0Bd6/p39WXnIhc2hhDVlIX
	 s5JFeT6zP00jsAWjXRdRB5WLu5+W3Njvth9GUoMmwFff98ozSorPBdE31o+4EKkVCv
	 COx2j4/UgKmZQ==
Message-ID: <sashiko-outbox-270150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: arm64: vgic-v2: Don't emulate GICV accesses for a
 VM without a vgic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <ayDvhcAkodpVRXO7@stanley.mountain>
References: <20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu>
 <86h5gfvkf6.wl-maz@kernel.org> <ayDvhcAkodpVRXO7@stanley.mountain>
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
Date: Tue, 15 Dec 2026 07:55:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KVM: arm64: missing Signed-off-by trailer in commit message
- [Medium] KVM: arm64: truncated email reply commit message contradicts
  diff
- [Low] KVM: arm64: missing Fixes trailer for bf8feb39642b
- [Low] KVM: arm64: vgic_cpu_base union init in kvm_vgic_early_init()
--

commit ec1b0ac44f149f24029a05f133a8c5fa499d24c7
Author: Dan Carpenter <dan@pereq.eu>

> KVM: arm64: vgic-v2: Don't emulate GICV accesses for a VM without a vgic
>
> On Mon, Dec 14, 2026 at 05:31:09PM +0000, Marc Zyngier wrote:
> > On Mon, 14 Dec 2026 15:05:01 +0000,
> > Dan Carpenter <dan@pereq.eu> wrote:
> > >
> > > The __vgic_v2_perform_cpuif_access() function needs to test for if
> > > guests have a GICv2, just like how __vgic_v3_perform_cpuif_access()
> > > tests for if you have a GICv3.
> > >
> > > It's pretty hard to call this function without a GICv2.  You need a
> > > GICv2 host whose GICV region isn't page aligned.  For example, a
> > > 64K-page host booted with ACPI.  Then you would have to run QEMU with
> > > kernel-irqchip=3Doff.  A configuration configured this way prints a
> > > warning in dmesg:
> > >
> > > GICV region size/alignment is unsafe, using trapping (reduced perform=
ance)
> >
> > This would appear at boot time, without even using any VMM, right?
> >
>
> Yes.
>
> > >
> > > In that configuration u32 reads and writes to the first 4k page of
> > > flash go to GICV registers.  Instruction fetches work so the firmware
> >
> > What flash? What firmware? It really feels like you are assuming
> > something here, but I can't tell what. Are you expecting something at
> > 0, which is conveniently messing with a comparison with
> > VGIC_UNDEF_ADDR?
>
> Yeah, sorry.  If you don't create a vgic the vgic_cpu_base is at 0x0
> instead of VGIC_ADDR_UNDEF.  But that's also where QEMU puts its
> flash.
>
> I *knew* that something was wrong with this setup and wanted to add a
> test for if (vgic_cpu_base =3D=3D 0) but that doesn't work because that's
> a legal address and there is a selftest which puts the vgic's CPU
> interface at 0x0.  Now I think the fix is to do what's in this patch and
> also send a separate patch which does:

[Severity: High]
The commit message is missing a Signed-off-by trailer, which is required
before the patch can be merged.

[Severity: Medium]
The commit message is a truncated mailing-list reply that ends mid-sentence
and contradicts the diff.  The subject and quoted text describe changing
__vgic_v2_perform_cpuif_access(), while the patch only initializes
vgic_dist_base and vgic_cpu_base in kvm_vgic_early_init().

Should this be rewritten as a standalone description of the failure mode and
the actual change?

[Severity: Low]
This fixes a bug where a VM without a vgic leaves vgic_cpu_base as 0 and
lets __vgic_v2_perform_cpuif_access() intercept guest accesses at IPA 0.
Should this include:

  Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")

> diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-i=
nit.c
> index c9991e24cb6b7..de8119af4d815 100644
> --- a/arch/arm64/kvm/vgic/vgic-init.c
> +++ b/arch/arm64/kvm/vgic/vgic-init.c
> @@ -54,6 +54,8 @@ void kvm_vgic_early_init(struct kvm *kvm)
>  	struct vgic_dist *dist =3D &kvm->arch.vgic;
> =20
>  	xa_init_flags(&dist->lpi_xa, XA_FLAGS_LOCK_IRQ);
> +	dist->vgic_dist_base =3D VGIC_ADDR_UNDEF;
> +	dist->vgic_cpu_base =3D VGIC_ADDR_UNDEF;

[Severity: Low]
Should kvm_vgic_early_init() initialize dist->vgic_cpu_base?  In struct
vgic_dist, vgic_cpu_base shares a union with GICv3's rd_regions list_head,
so setting VGIC_ADDR_UNDEF here leaves rd_regions half-poisoned until
kvm_vgic_create() runs and duplicates the initialization already done there.

Meanwhile, __vgic_v2_perform_cpuif_access() still lacks a vgic_model check
for KVM_DEV_TYPE_ARM_VGIC_V2 (unlike __vgic_v3_perform_cpuif_access()) and
relies on U64_MAX wraparound.  Checking vgic_model there would avoid
touching a GICv2-only union member in model-agnostic kvm_vgic_early_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ayDvhcAkodpVRXO7@st=
anley.mountain?part=3D1
