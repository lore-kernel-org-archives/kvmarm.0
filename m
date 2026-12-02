Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233495;
	b=pa27+bPRQWSf/dy8FwoGL4in757Hj0m6XQigdTbSLRQZLGNH2RDIQVuSKhdFg0+2FLxO
	 OPMfvlotLFU+xsZ+IAF9LYOxyMDqn37rthVUY+FFwqQ/07p5TW0SfuySZWAazVweN4BuI
	 6o5VBdMzbpeXB3GFMy7+fwzIe4i6HWHK7YiDINZF8/9Y1NWNKyTU24FgwPLl6oPqMP1Tq
	 hocf2ZYZiO6qJy4gLwBENIG/xwbzxf+qd/YITqRZu4Zi6iShhZOJctZdsme8X/LCRAYV4
	 pAQrzID+F0wcNlot9tBNuEBr1+OhkwyDXtW+cMS4bS8dNFOBWK3l89pFx29SmZ4j0ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233495;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4ZkhSSRnEd2HtiEaE5CgweGeYsYeu14+xni5EMIBRwg=;
	b=CJfJTkBem9p1Bb7CecG/HTRhEoCEnpTr8Lu01b923UM/WdOmo6RBpc28bZu2Bp9VusxG
	 VOVNLy71SUbOkobzelstZJPoKjQBPHJ5lvZbzaZiPpjVqJ75rr1GY9H2mUE/eBBnvbck2
	 tx7rikW9vZCRxD/ZttBWleteTEsIJ1xDyiuUHspSFlxpajIzoj3i379SJnJwLWZGBM49J
	 KNTy3stGEHy1bLAETvYU8RZSqHVBn0j2Qk7fxYHUY96ur/UABAcRIYtvc0+QFsKuRTOAT
	 UbquXSq/J/pmpBTGwJfYDmnXLEMnNZl0DV2vRLhfDl15j46iH/m27uZ7RBgL8nIlzsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWAb8h6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58A7606A322;
	Wed,  2 Dec 2026 17:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWAb8h6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319D91F000C1;
	Wed,  2 Dec 2026 17:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233494;
	bh=4ZkhSSRnEd2HtiEaE5CgweGeYsYeu14+xni5EMIBRwg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QWAb8h6iqJnYcFqDaUg9Ct8pkQ9erHeqj/TY9y8K+1ANV91QJbqA2/q9fSDEqJb2r
	 pYnSQj9+7k8KS2O5msOdIdEDCXOyldWPFoP+3Hkz+FlpPj4pOl4si5peRsCZuGRnBL
	 gFCTmAuUPPFtZBdXKJ0MyGU0XlGTG7UZEHr2+EnxbLuh0f5nTYZfFM5REKjzELiD6g
	 PAn0ywiEFNmgF4zyLVG8oZJRQImgRvpQWsXBLTJFL7VfdCDjqT4bQi8E/5vmB3uOTm
	 k3tm6/MrxLutSvdukVG1NmQfVdpfyrdPxB7OOPsM7hMAqlIEWta0RXLyAhFYdtVLg3
	 NkwRQJcwn3NrQ==
Date: Wed, 2 Dec 2026 09:44:52 -0800
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>, Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>, Neal Gompa <neal@gompa.dev>,
	Radu Rendec <radu@rendec.net>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, asahi@lists.linux.dev,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 1/4] KVM: arm64: Track IRQ and FIQ exceptions separately
Message-ID: <axBZFOJdHCKffgf8@kernel.org>
References: <20261201204502.1813335-1-oupton@kernel.org>
 <20261201204502.1813335-2-oupton@kernel.org>
 <86cxrjyfld.wl-maz@kernel.org>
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
In-Reply-To: <86cxrjyfld.wl-maz@kernel.org>

On Wed, Dec 02, 2026 at 01:30:54PM +0000, Marc Zyngier wrote:
> On Tue, 01 Dec 2026 20:44:59 +0000,
> Oliver Upton <oupton@kernel.org> wrote:
> 
> [...]
> 
> > diff --git a/arch/arm64/kvm/hyp/entry.S b/arch/arm64/kvm/hyp/entry.S
> > index 9709905f21b5..7d38bae49d31 100644
> > --- a/arch/arm64/kvm/hyp/entry.S
> > +++ b/arch/arm64/kvm/hyp/entry.S
> > @@ -48,7 +48,13 @@ alternative_else_nop_endif
> >  	// synchronization event so that callers don't need ISBs for anything
> >  	// that would usually be synchronized by the ERET.
> >  	isb
> > +
> > +	// Both a FIQ and IRQ could be pending. Arbitrarily give precedence
> > +	// to reporting a pending FIQ.
> >  	mov	x0, #ARM_EXCEPTION_IRQ
> > +	mov	x2, #ARM_EXCEPTION_FIQ
> > +	tst	x1, #ISR_EL1_F
> > +	csel	x0, x2, x0, ne
> 
> I think this has the potential of going wrong on an NMI capable
> platform.  Not that we support that yet, but it is around the corner.
> I also wonder if we should simply re-encode the exception types to
> better align with ISR_EL1. In any case, something like:
> 
> 	orr	x1, x1, x1, lsr #(ISR_EL1_FS_SHIFT - ISR_EL1_F_SHIFT)
> 	tst	x1, #ISR_EL1_F
> 	csel	x0, x2, x0, ne
> 
> should do the trick.

Yep, works for me. I've got this applied locally, will include it in a
respin if that proves necessary.

Thanks,
Oliver
