Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606349;
	b=KBmZN8SkYU78hAYcApSHpI7ausiXb9dn7OJSeE8b1yulkcuJRZ3EVxV2YK6FEkA6920l
	 ImB50mCUNbJNaeuCX0ygIrqVUvJ2+Vj/uAeb7rPeJmSL7eXYlG9TK05qdjaJFhgHpFkW1
	 OYD2rG1Orst4BIn9mEHgEsGMbDP/r3ru4zU1APYyPm79S2ExZ/0ZpOCyw9NZep5KI5y5A
	 49HqoIWTce+xu5hzJkctliI1CPdfQvIPZ8W8soR65ErBzupljS0pwC4sXB68zruvP39JF
	 OwcSrRI8cIebaFhdTpBfJDkmiBuJNPCozu1vDvr0EsRskBp+0bNjgdXBxTvqueWBCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JKtCOtdp21OC+GTDo1eVjNM5CcKFdTfsrWAgEAW/F/I=;
	b=rwxuV2YyINCCL15x0MY6JcgcPv0/kzijsLa99J+mOU4siQJFE8EC2HVSlH2ks6xD5Oc3
	 jpi13GSadCgRvoFnbcHhZMvEqYn2OzX+E+XeVOIVraVG8W4yup3xNkYE0UdGeDqHYcHI7
	 uEpP1bqrF7AEvw2QFkkr+1SVnzXvrfMPdhN1V6o3i2XTmSI/uBEL1nKr+qnYcpi/hd4yq
	 /1qU4QvK4+LjmsYMEWuEJe2B4cXGIty+/Ha5/rvEfrqx8eXPyNclEz/eJjbpkuUlI5EDD
	 YhFKRfYl6tD/LuCIgN3VzaM7TnY4xcOsXL0gfx8IF70eIdLxp4NA1Y3wtHL+sZQYgTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTlLXQvY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D60606A334;
	Fri, 18 Dec 2026 15:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTlLXQvY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68561F000DD;
	Fri, 18 Dec 2026 15:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606349;
	bh=JKtCOtdp21OC+GTDo1eVjNM5CcKFdTfsrWAgEAW/F/I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RTlLXQvYXrhUJ8ihLNiJFEESDHbl7NJAANfVrb6C1EwGXZny/xxYHW6Dk+iCdINNG
	 u9IC0OHhH988JrExuhsV5bt+i9ijk8dNt83FP1jeQjd4hXOPfWY3vguwm9jbrj/M+8
	 KEw5YgZLrs4wBHXiTvdP19VMvgD5gT+ywiwQDhbqMozsYDvZx2v/2f63FV6HHXyxE+
	 HQYD05qLxK0j4MPkdvU/aalHqQTZdQ9B9LW2TCF/PYhMQKNbPizlr7pnKn6nAfCRyj
	 sOF5iD+jfGTXHygEl0csgBIjTe+QSQes7C0Wr+w294cjt+8pZIladXcw3Eqs1OKSBA
	 YnYZq8M8m/5Uw==
Message-ID: <sashiko-outbox-277985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] KVM: arm64: vgic-v5: Unblock WFI when enabling the
 IRS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Zyngier" <maz@kernel.org>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
Cc: "Oliver Upton" <oupton@kernel.org>
In-Reply-To: <20261218145455.3631025-8-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
 <20261218145455.3631025-8-maz@kernel.org>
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
Date: Fri, 18 Dec 2026 15:05:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: missing Fixes trailer for commit 0829416d816e
--

commit 7b757c366c7cf0a2fe5012e0cee6f1186fa9a751
Author: Sascha Bischoff <sascha.bischoff@arm.com>

> KVM: arm64: vgic-v5: Unblock WFI when enabling the IRS
>
> A vCPU entering WFI while the IRS is disabled does not request a
> doorbell. If another vCPU enables the IRS, the reload request wakes
> the thread, but the halt loop does not treat that request as a reason
> to leave WFI. It can put the vCPU back to sleep without making its vPE
> resident, so subsequent interrupts cannot wake it.
>
> Use the __vgic_reload() primitive to force a reload on all vCPUs, kicking
> them out of WFI is they were there the first place.
>
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Signed-off-by: Marc Zyngier <maz@kernel.org>

[Severity: Low]
This fixes a bug introduced when vgic_v5_put() stopped requesting a
doorbell on WFI while the IRS is disabled.  Should this include:

  Fixes: 0829416d816e ("KVM: arm64: gic-v5: Set IRICHPPIDIS based on IRS en=
able state")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218145455.3631=
025-1-maz@kernel.org?part=3D7
