Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606348;
	b=1DkWkFNvQ8sJF95fLossvzS76NH8OFLpm3n6jaAa6cPu/BrUCTy0gj0Qf2UammACicIV
	 p/yPXgSEuSZzRpTA6GntbuTJRoIgmKZqosTmoxggyai+E92kQ+SML6DbD+ObXBnRZawcN
	 iyl8GVi23cOYVZhDLIW/zTKpM7vXJkOZFfFjDNTJ646eXcGO3Tlgtpu96sRfCSuefic/e
	 8JLjeROclRfFWnOG26FbHAn30CtOjOxZJpiDfBFXel58zlXtca6D7zjvvVH1ZlayIIZ9P
	 aiqZPHhgYyaF3jrZV9qcUvWXVNH13JzBuToRJyKarvoFVTlbdvgGrUDush08NTGbVmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0Tk2IrnmGvp73OJO6+BO+VNJ6EMkbu6R7vA+k2NV7ZA=;
	b=gHw/4d4u21IkYQ3lrz/rS3HfMhdDC35BLxrHsZjfRxShYl8IuYF6icaEioHKcDp7x3PX
	 eipRoCwYkNNFvp4el5uUBnyarATrZH/XheLy9jE7JPCcfH6u+gvVLLiU4D6kjDqDSqk3n
	 FKFYqqhaaAQZjBUN4ynMDsgK8Pf2etgjC9F855BtmaF1XakMWtuAyLDlpCmcNkC4hxfDD
	 Y6mozFHo4DMzw4Ws/VPeZx2Jn7vC/ngZXnvLQjPVdJENjwNuUbesocp+n5Jxl39GSLJyS
	 I63PGTs5KHM4OQ/OQr1CDcpw43RaWPVRY19Oa5FSpM3fGBw2kbsR6yFwCBO91wPEaHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5J4fmd2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8E0606A32D;
	Fri, 18 Dec 2026 15:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5J4fmd2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4480E1F000DB;
	Fri, 18 Dec 2026 15:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606348;
	bh=0Tk2IrnmGvp73OJO6+BO+VNJ6EMkbu6R7vA+k2NV7ZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d5J4fmd2AqqYZQOD5dr5Q772TDUQ8kakX9ORVrEadhxGgCeA7KXNAwWteMJ+yAF+y
	 YfdrWvUb7JkIGhf3pbsBTHl+tj0okzR8ofSnHfrzlLRtx5c9Y3Yemb1IH7n7xjImpO
	 Y3GkHwRTe0fotQzfQjtX4gqqKPHexETO5hdIl1+SsjUuk86zkRX+O40UefVjWuYSYy
	 GBh3dVSdZ/GQ/kb+5xEpIMPDs73rO8cgzLrcX19nm9JeEDtRH6jOgXVxM3PVSQHQ8Q
	 BwK+Z6Dvdnv8diHhT0Rf1u7T+/cduL88abj2qVZK6MBwL4qv+Euutz8im4qRtqPUVp
	 TC8HNOZsG97fg==
Message-ID: <sashiko-outbox-277984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/8] KVM: arm64: vgic: use a common KVM_REQ_RELOAD_GIC
 request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Zyngier" <maz@kernel.org>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
Cc: "Oliver Upton" <oupton@kernel.org>
In-Reply-To: <20261218145455.3631025-5-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
 <20261218145455.3631025-5-maz@kernel.org>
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
Date: Fri, 18 Dec 2026 15:05:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: empty default label in check_vcpu_requests()
  breaks gnu11 build
--

commit 5ed813d59ada33a524a74eb86e0344e0c75ac3ce
Author: Marc Zyngier <maz@kernel.org>

KVM: arm64: vgic: use a common KVM_REQ_RELOAD_GIC request

This commit consolidates KVM_REQ_RELOAD_GICv4 and KVM_REQ_RELOAD_GICv5 into=
 a
single KVM_REQ_RELOAD_GIC request and dispatches the reload in
check_vcpu_requests() based on vgic_model.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 64203037dd119..c1403a5dd1a1d 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -1282,19 +1282,20 @@ static int check_vcpu_requests(struct kvm_vcpu *v=
cpu)
>  		if (kvm_check_request(KVM_REQ_RECORD_STEAL, vcpu))
>  			kvm_update_stolen_time(vcpu);
> =20
> -		if (kvm_check_request(KVM_REQ_RELOAD_GICv4, vcpu)) {
> -			/* The distributor enable bits were changed */
> +		if (kvm_check_request(KVM_REQ_RELOAD_GIC, vcpu)) {
> +			/* The distributor/IRS enable bits were changed */
>  			preempt_disable();
> -			vgic_v4_put(vcpu);
> -			vgic_v4_load(vcpu);
> -			preempt_enable();
> -		}
> -
> -		if (kvm_check_request(KVM_REQ_RELOAD_GICv5, vcpu)) {
> -			/* The IRS enable bit was changed */
> -			preempt_disable();
> -			vgic_v5_put(vcpu);
> -			vgic_v5_load(vcpu);
> +			switch (vcpu->kvm->arch.vgic.vgic_model) {
> +			case KVM_DEV_TYPE_ARM_VGIC_V3:
> +				vgic_v4_put(vcpu);
> +				vgic_v4_load(vcpu);
> +				break;
> +			case KVM_DEV_TYPE_ARM_VGIC_V5:
> +				vgic_v5_put(vcpu);
> +				vgic_v5_load(vcpu);
> +				break;
> +			default:
> +			}

[Severity: Medium]
Does this empty default: label break the build under -std=3Dgnu11?

Labels at the end of a compound statement are a C23 extension, so older
supported GCC versions (8.1-10) reject this with a syntax error, and Clang
17+ emits -Wc23-extensions (failing builds under CONFIG_WERROR=3Dy).  Adding
break; after default: avoids the build failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218145455.3631=
025-1-maz@kernel.org?part=3D4
