Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607134;
	b=IfnoAfMjRJotueNbsfqAuAnLYFk/D7EXgpcN717JjNLp1SIGID1yOrWvy4Mlkb7VsE7O
	 NfszJu12akVdCfTG6vs73wO7CeqBVghH5/bFPxXVcVR9NjSLdFaayD5EaOxlpkaFpc0vp
	 yEMwqVemyMdDS4VVDpcCL0d5XCHn6/9zXQMwcZnk8RF/T/itS7JCdOB4zxGSng6PqXCnU
	 KJKGYte7lYJYpNaGt0v+ToUNkUxAVIXp0Cb3PvDvGhMmHvYlf57OJyFBE3jfoFBZOnDHO
	 v3jI2lx44b1fWzQORlU25aO9CBb6zlpguyAxc4m1l6HqKXe3+nkWLgAK2CVcMN+FaNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iae4EUtjuNU5w06RjMSVJ3zJ+55UA4PNp/cNemiimfI=;
	b=IZo2OzmsfyjSTlTWAPb3RxwBDNfNARQeEeSPDkWfw5R10evAc11+TSv9P0HbHOMwR0jH
	 cbWXKZA6FSzO7uxMye8eKo3xBAOdO2wr2jhCBGX4/k6+pBgrU5qQcN4/o4Eoh/r0iva/j
	 pAkQrVRWa5yMjzVFU5HAfTGeerL/b49y5hFHHrhvh1DGxzgbEbiLrd1Mnst/p32QBtDPF
	 Ulig0Nry4ozGFkrkKRijVNuNYsgJOB6o5L2pfhqfauSzy6V0UQb5bEM6lTocrs//MEUTr
	 hBFjGLI2Fl2Lp/1XM6RVxF1Pm8Ose4wXH2lnNEmC5r1XLEHkuvpTuovhWlRLg7BATgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5kanubV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA55B606A69D;
	Fri, 18 Dec 2026 15:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5kanubV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1691F000DB;
	Fri, 18 Dec 2026 15:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607133;
	bh=Iae4EUtjuNU5w06RjMSVJ3zJ+55UA4PNp/cNemiimfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S5kanubVj1JprFkALsp0cxdghf3gBYEQ7WZCYwRBgcn67gjUklRWkhXF5bdjTXZs+
	 KzwyFINIqR8kXGyKOZ/ajK9ihsBqgdXBJahwUZ5bk212NKu+s46s3F/B66uEZTAqEr
	 95bX0r09YoU1z4QZ6++6XPE6LSeoYa+et40eTR1zkcE0lRzE7YdT1Pt8x3dTXHuhfR
	 pNDIgcKxQUSlBCLpNgMtd9eC4Jycaqi2tyvFnM7NjA6x/lCm9o0NDy90cxKAqGNUU8
	 l2PxDEhcuQd1IIUO8Ijx8GdlhM/oAYL4iln7/1zecl1AQoWURS8pssU0YrTv7FnhzA
	 BEfNN3rNfGikg==
Message-ID: <sashiko-outbox-277998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/8] KVM: arm64: vgic-v3: Unblock WFI when enabling the
 distributor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Zyngier" <maz@kernel.org>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
Cc: "Oliver Upton" <oupton@kernel.org>
In-Reply-To: <20261218145455.3631025-9-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
 <20261218145455.3631025-9-maz@kernel.org>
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
Date: Fri, 18 Dec 2026 15:18:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: missing Fixes trailer for GICv4.1 WFI reload bug in
  vgic-v3
--

commit 7deb78e3c0e4eecc824a0cce7938b945b682545e
Author: Marc Zyngier <maz@kernel.org>

> KVM: arm64: vgic-v3: Unblock WFI when enabling the distributor
>
> Similarly to what is being done for GICv5, wake-up from WFI when
> the distributor becomes enabled, reloading the state as needed.
>
> Signed-off-by: Marc Zyngier <maz@kernel.org>

[Severity: Low]
This fixes a bug where enabling the GICv3 distributor on GICv4.1 only
requested a GIC reload without unblocking WFI'd vCPUs, which could leave
them sleeping without reloading their vPE enable state.  Should this
include:

  Fixes: d9c3872cd2f8 ("KVM: arm64: GICv4.1: Reload VLPI configuration on d=
istributor enable/disable")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218145455.3631=
025-1-maz@kernel.org?part=3D8
