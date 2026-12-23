Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056219;
	b=YtPb/tOzogVlbATeRBMxOtJHdiiVxQRpDLyFd2qBG+o09O8uGi83JY/2n8TRH0Hr7eo6
	 McKzngE4wWSGxdHF8Z2OretFfQQtK+Ok20C/UKdnsaRhEHR7au289RPOU1Q32GXRofOPO
	 nUJLPXZp6qTNUtAtPZ/btBmsL6snfrYtiYOR/JSAGYiSz9mMlKFeIiLtE17qjLP+PHJRL
	 fq2sK0EFKPJ0xb+cXjxs8YoIE3TZBZOSyzUozH92IOl9ua0IOipliHtmfjQSm+H7Yqhpk
	 soXnHDpVaPXRscHbBVaXCkZxwj+lje/sxNDx6YPcAGosQO4AnIRq23vqscW9foBXgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056219;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f8p/QB6a+TU2KBJXj4ZdcD2f10LPJBJR6233nOdQobA=;
	b=Fi4y2W//HLh4I0/Qk1B8VSDgm31ByYJAD8akGv1LSymk6Va5CJu0DYD68Dvy0YOPyaJw
	 o++0mATPBvHWN2/Yzyl7w2fKR1KtbiAHOnb0O7AEv6kzedEFZbThj/7YpLI9l+9WzvC55
	 c2oUJZsNwC5/ooncsuBkRWkbmA/cDwrwmTdlysWoJcaFEaO5INdSkUlzl9yNprPgzRJOX
	 attrJjsVCAcRlSEqEzsjAi+6EP95v4fzgM3a0E4N1Xl97ZAFzSsjIC8AEmEPbaDe1E/72
	 mvettIY6eMtwe/Qc7RjqZ5+URCFAvkorIisHyktSV04JIOj+2weFI/f4SVU91nrUmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeMAbHsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436B5606A31A;
	Wed, 23 Dec 2026 20:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeMAbHsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92EBB1F000D9;
	Wed, 23 Dec 2026 20:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056218;
	bh=f8p/QB6a+TU2KBJXj4ZdcD2f10LPJBJR6233nOdQobA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HeMAbHsWFexWdyf5jCUOYd+gx9/+aRRFBh2LeXSG3ceh9l4kGZJ3KbEHCkArB8SQK
	 Ej4HGL6cvlNyvUFS7uKpELsOi53hTimuQIjKioA3hxiIwnydK+zAahkEmuAZxMVwJ/
	 svw0RG3G1MMlkqpsZ1ImGqlq2Z0Yrqj7OAIYwM+naOLNF4bmBCJVL9FQysUEAQ4Nf+
	 T157WO1UHSPuaOgF6dwu/mrfCQObclh+2tj1PcjCZo8gHDY6HmuTkaDXx4p3TpsvjV
	 /5qNgxzPdOA18n4R9yx7JBjdezvXyDrcr/B6DsGcVVkioIOV7Mazp2j421RvmMGIRb
	 O4+vC0PuqfDlg==
Date: Wed, 23 Dec 2026 12:03:37 -0800
From: Oliver Upton <oupton@kernel.org>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Message-ID: <aywpGSfJYpr282mA@kernel.org>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>

On Fri, Dec 18, 2026 at 02:21:02PM +0300, Dan Carpenter wrote:
> These are minor bugs that affect vgic initialization.  They come
> from our formal analysis at Pereq.  I don't think any of them have any
> effect on real life, but they're hopefully easy to review.

Besides the sashiko bug and my changelog nitpick this all looks good to
me, care to respin?

Thanks,
Oliver

> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
> Dan Carpenter (5):
>       KVM: arm64: vgic-its: Reset ->vgic_its_base on error path
>       KVM: arm64: vgic: Don't lower max_vcpus when kvm_vgic_create() fails
>       KVM: arm64: vgic-v3: Reject REDIST_REGION after a legacy REDIST address
>       KVM: arm64: selftests: Update the mixed REDIST_REGION and REDIST test
>       KVM: arm64: vgic-v5: Read the VM id after the init check when saving ISTs
> 
>  arch/arm64/kvm/vgic/vgic-init.c               | 13 ++++++++-----
>  arch/arm64/kvm/vgic/vgic-its.c                |  2 ++
>  arch/arm64/kvm/vgic/vgic-mmio-v3.c            |  2 +-
>  arch/arm64/kvm/vgic/vgic-v5.c                 |  4 +++-
>  tools/testing/selftests/kvm/arm64/vgic_init.c |  6 ++++++
>  5 files changed, 20 insertions(+), 7 deletions(-)
> ---
> base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
> change-id: 20261218-vgic-setup-41016b4ba041
> 
> Best regards,
> --  
> Dan Carpenter <dan@pereq.eu>
> 
