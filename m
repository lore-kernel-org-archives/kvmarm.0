Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593223;
	b=QBsCdrM5wWR3oNCeKFhIzHxYjwlDCQhtHYs2yzgBdUrz/W6evJJkdeFNNqSZ1d2pxVKc
	 /2TtIxvZ1/kWxqSVuQfR31jnxcGPOkOf+hXsJoV9ePM7hH1stS43Q4vPikAG0qPGL+YCD
	 4M/H+EphMcSfvAP585EXRhvAf+XvH2Aw32pC/NeHYQWmHtpWA9ngG5CsMHyvY9T0WYdQO
	 NZ+zDBHRSBFXB5zoQYekv6HMeiv+RcZGkC2YAbVkdpjW/5vk2zfZtWnQHVyq8ZplWtPS4
	 JK1GyqXzquKe0nYf2MCXsrIp65Vska7QtrfVbf7FHDudxNZ6fTY+7/ciqMvgl+usITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=z2x9W2z/0T9jFf52K+l3xc5G6qIihJ0Q82FShBe276k=;
	b=tqSkw/8Hga5DO4WGbMQOb1paT19BMvDw2thJbiMcoZi99/UqtLwOU1QobjX9tutSZd7e
	 +CEAS159ZSO9G98ykEPu7fGDGMTiarYSitaYTXnZzQJwgE6lCk7ilH368Ze4hGwh6LS/y
	 IYhgLYN8CpLh2bE1ieJTLgdsWQLZe4o6XMCTJIWBW44F2XQBnkIv049oJnNsrZBQC5UVi
	 xHbEFEuCb6DG+rZ02kQ6WCZ+IjObxTLLgKK7zLg5dKv+mh5RwDYQKS/bm+wz6Er7a4B7s
	 WYL5XSsfb3yWEbuieuNCKQ51DL5wRcT2jjCkkBRrb7CrXvJ5aunIVsRZPUIF/ZgjMyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ca0KMMDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA2A606A324;
	Sun,  6 Dec 2026 21:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ca0KMMDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB1F1F0093B;
	Sun,  6 Dec 2026 21:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593223;
	bh=z2x9W2z/0T9jFf52K+l3xc5G6qIihJ0Q82FShBe276k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ca0KMMDwOTFdTNEtYY/+7HsvPvX6LyQ/+VAiHpavn8ujX4Rs5HsnCLQ1hWW+yyJG8
	 agD8mt2uL/mW2c33taRsArVj7jTbuuiYwaN9LiujOtszCdXkVVR9ZkLVR61/PH6iB8
	 uUoAqa1DPOVLdAZFNKVua02y7oC/u2m5i2I64C54Vv4ckGlkbjaYz4Skcy0uRkicp/
	 ShW9u/ayJ6e99LXi1rmFO/CsP2nuhqVVfEh/LNWKHZ/2ggV3D6z7XTsQIqmKM96TOo
	 SOzl6JlUbnVDJMxUhvdBjtedH9O/6Q2o1LFNd5h50WEQ+ec9tB4Mw9HNANBCU7rPIP
	 P7SAdzHtE3rcQ==
Message-ID: <sashiko-outbox-252871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] KVM: arm64: vgic-v3: Use the minimal BPR for the
 emulated active priority
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xuheng Li" <xuheng@cs.columbia.edu>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261206-vgic-v3-active-priority-v2-1-5319af0896d2@cs.columbia.edu>
References: <20261206-vgic-v3-active-priority-v2-0-5319af0896d2@cs.columbia.edu>
 <20261206-vgic-v3-active-priority-v2-1-5319af0896d2@cs.columbia.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 21:40:22 +0000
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
- [Low] KVM: arm64: cross-group BPR masking question in
  __vgic_v3_read_iar()
--

commit 1ecd88f992470158039799d777e7baf6f6b9730a
Author: Xuheng Li <xuheng@cs.columbia.edu>

KVM: arm64: vgic-v3: Use the minimal BPR for the emulated active priority

This commit records the unmasked interrupt priority at the minimal binary
point in ICH_AP{0,1}Rn_EL2 when emulating ICC_IAR{0,1}_EL1 reads, and updat=
es
the preemption check in __vgic_v3_read_iar() and the priority check in
__vgic_v3_write_eoir() to match.

> diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3=
-sr.c
> index 2dfb5ff9db575..f58817967ab0c 100644
> --- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
> +++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c

[ ... ]

> @@ -746,13 +743,20 @@ static void __vgic_v3_read_iar(struct kvm_vcpu *vcp=
u, u32 vmcr, int rt)
>  	if (pmr <=3D lr_prio)
>  		goto spurious;
> =20
> -	if (__vgic_v3_get_highest_active_priority() <=3D __vgic_v3_pri_to_pre(l=
r_prio, vmcr, grp))
> +	/*
> +	 * Only an interrupt whose group priority is higher than that of the
> +	 * running priority can preempt it, both taken with the current BPR
> +	 * (CanSignalVirtualInt()).
> +	 */
> +	hap =3D __vgic_v3_get_highest_active_priority();
> +	if (hap !=3D GICv3_IDLE_PRIORITY &&
> +	    __vgic_v3_pri_to_pre(hap, vmcr, grp) <=3D __vgic_v3_pri_to_pre(lr_p=
rio, vmcr, grp))
>  		goto spurious;

[Severity: Low]
When ICH_VMCR_EL2.VCBPR is 0 and the highest active interrupt belongs to a
different group from the pending interrupt, does CanSignalVirtualInt() mask
the running priority with the active interrupt's own group BPR (or VBPR0)
rather than the pending interrupt's group BPR?

This rests on a GICv3 architecture detail that could not be confirmed from
the kernel source.  Because __vgic_v3_get_highest_active_priority() combines
ICH_AP0Rn_EL2 and ICH_AP1Rn_EL2 without tracking which group owns hap,
__vgic_v3_read_iar() masks both hap and lr_prio using the pending group grp.

If the architecture masks the running priority with the active interrupt's
group BPR instead, a guest with VCBPR =3D=3D 0 and VBPR0 + 1 !=3D VBPR1 app=
lies
the wrong binary point to hap, allowing spurious cross-group preemption or
returning ICC_IAR1_EL1_SPURIOUS to suppress valid preemption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-vgic-v3-ac=
tive-priority-v2-0-5319af0896d2@cs.columbia.edu?part=3D1
