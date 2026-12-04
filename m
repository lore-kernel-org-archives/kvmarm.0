Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386552;
	b=zJv4hgky2Q/osH1P4IB+7OMuAjdtp0Z71l5eDGFfzPR69DlJ3yvx9PUX0Vjjl9td8XY+
	 lsHIyk2pXOog3QI60aZxD8eS7cS0HD6U8AOrlSUUAPW54NDPIyenWRYpbO5voNU8+EjlP
	 2QiJFaeneJU7bb0pgMhHgNF+F8N7/ZTGef9ylglhBEmxMjaHHcvu1qUkPhGHgwZjYPBjo
	 z8ZmsIFl8rqa4NcC6m0xZ4tkiabrv1kNT/T3p+fSokl3myjlBEQzRYGWfrx+fjGs5XQEv
	 8EgZRwgYS4ixLK8lGCwTwI8qPyatcZkJaoNqRnZMoI58D12AaJJo6V0/T89G9+spYRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bGOjOWkcQw7Bl6hHf1C5HTtJafSDAvv1TF/IRs71DuQ=;
	b=nPSYp2N3wT5+Dmi/HTtJRTEhOld9mgCOez6jDOkMIQhloYUK6XK9Kn+uMOwoVetQ8JBB
	 ASd1c4IlSTN+q5Qgj8IhwuXYHRRqvMKj9SqHQ457Cna/Gg2XHfOp66AB9kb5F9z3gaOOz
	 OyTtcLMn0TJT0EMlXp5nRicoKa+RluhEQwB/6AHR0ROIZk3mk65F2yQxhu1hpj+82G9mc
	 RATbTayM4dwPOHh8m9zssK2TDLe4JenczjPaeWr0rTdC5mR6EtPv7wlO0cVGvVBEdYRz5
	 eq16gxQRVjQNWQO/uehShqXkS77qiN1vah58o7pvtlA5uYJ0LcGjXhhCCGq++kT7g2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy6zxWwS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CCA606A332;
	Fri,  4 Dec 2026 12:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy6zxWwS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0003F1F000C2;
	Fri,  4 Dec 2026 12:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386552;
	bh=bGOjOWkcQw7Bl6hHf1C5HTtJafSDAvv1TF/IRs71DuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zy6zxWwSdNGFTI3Gx64Zr4pJbqCDWFccidlcdoldtfuCt3Os1wItyp8DxRJUpRpjX
	 PuES+/NhLAcMs3cjwbtOTwpkWsecNEpO2OsX/B+DL3cAPjKRWHuqUD7D1ErsVl+JqB
	 dXjihl0GCUJWkky5d5+ItWB/HtB12TKsofGBxfuXVpibqTLWB1PhEStFUADxJkWr9K
	 RPOkG/PdDOxtOqVP7Y7FinZitT3597ZhvGTIIWrWmaW4OvFkti83/+V4WXDyimpBYn
	 3i+EDFj55f/5Ce4R3Wmi0RS+A8gp4Jxo7k0obbyo8BXcdWDHFzId2z20fzhu36F7zv
	 a9UpNUa2NEvzQ==
Message-ID: <sashiko-outbox-249773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261204115725.45272-5-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-5-steven.price@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:15:50 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: missing GFP_KERNEL_ACCOUNT for realm->sro in
  kvm_init_realm()
--

commit c9247832a90b04b03d28464012e13d88047af6a2
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Add basic infrastructure for creating a realm

This commit adds skeleton realm creation and teardown helpers along with
RMM IPA limit checking during stage-2 MMU initialization.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> new file mode 100644
> index 0000000000000..6a8bff1d8d467
> --- /dev/null
> +++ b/arch/arm64/kvm/rmi.c

[ ... ]

> +int kvm_init_realm(struct kvm *kvm)
> +{
> +	struct realm *realm =3D &kvm->arch.realm;
> +
> +	realm->ia_bits =3D VTCR_EL2_IPA(kvm->arch.mmu.vtcr);
> +	realm->start_level =3D 4 - VTCR_EL2_LVLS(kvm->arch.mmu.vtcr);
> +	realm->sro =3D kmalloc_obj(*realm->sro);
> +	if (!realm->sro)
> +		return -ENOMEM;

[Severity: Low]
Should realm->sro be allocated with GFP_KERNEL_ACCOUNT?

kmalloc_obj(*realm->sro) defaults to GFP_KERNEL, so each Realm VM's
struct rmi_sro_state (over 2 KiB, backed by a 4 KiB slab object) bypasses
the memcg accounting used by sibling per-VM allocations on the
kvm_arch_init_vm() path, such as supported_cpus and pgt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204115725.4527=
2-1-steven.price@arm.com?part=3D4
