Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828338;
	b=vnEO44Mdbwv2jCOh/BSsuwraPvTXTJgtS1+S1INH+L0zIFvB8gyaJK5f6XzLOhAv1yBs
	 xFlLHmp7ZhjpveDqrCFGuOr2NtUJEBMogzS/UysXb+q974RqVA9PFWOyOgzsvvJCwyFki
	 cm6gUTcU49xiu93ugWC24DijrvN+OYoh5Fq10xtcfg95BfQ2/sGJwvC8UbzF6ZbATHz3A
	 K9rcUt0GYsOatX6Mj23UDk9sQ7dR6+Y6julgTrxb7555iYk7QBmj04pHuzYPz3AQfb8Fs
	 KAAk32fRqW7sJkrkNRO/lX0lQDcTnBmm1SFmIg8YVn3F49lXp+70i2A9u08Rg0fvjtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828338;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fZmT570JtPK9x1B7sUTXvNJg/j1BePfZMPilqQDLAx4=;
	b=nhjnjDNEWFIKmpWpF6DubvD198CERLKMbUX6cGFwKs0rK6ocJZBEUoEq/3FNDOEOHQQJ
	 VmPnuvtWp6B2tGJEtFrQZFy+q7YAGM30zzQUzboY+3mIi657aX3ys3FRWkPq96uuIaDFh
	 0W4NnmtLdAL7OMWmKW9n0EdJw/2pR31ViZiXtJlE4VM5Ti94M4P80tp7bpri8yI0xpgkD
	 a8RPdtr2BVZ2PF4liJ+oOqvKdswpZMhzRBzA8Wmu/h7+ZLiwGtllp5UQriUPGLp6PEyNq
	 rdk0jVOb5pjBRdSGY8xVtg31SyHauFjDXeio/ZfxYZQBk+aEJFErvRCrsL9Ej98YzPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTnlzvGR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D29606A339;
	Wed,  9 Dec 2026 14:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTnlzvGR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13401F00A06;
	Wed,  9 Dec 2026 14:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828338;
	bh=fZmT570JtPK9x1B7sUTXvNJg/j1BePfZMPilqQDLAx4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hTnlzvGRhSXFHifS/vpHS+J6cm52lnWeaVX0BBhR1ObyfYzZ6CQaF5Q9h2NbgHHo+
	 RVCC5McUM+YaE8VowE/pjkMIfl/c/h+aRKdBHmKkhKwrqrm4gsF6Dfyp31FltLh/fq
	 hfneT2hskWfK+u7NEfLNWBs0T5dXIFVDlq2aMr76ADyFdql42OIgcgrgb+/MD/y4lx
	 ocYqO8Y21GLTaGpmNdqWAe5T/efFrY55UlzhLZF9OeK/E/i6uk3ZaFm/5oqBiKIIl+
	 CSdwvjVLp9S6eoBwMuBKUkraB3Q7ieJ1KFsqczSh/FgGMSOJcAN1tmp+DEIZPX5Yg3
	 BXOjlPKREeMXg==
Date: Wed, 9 Dec 2026 14:58:50 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jing Zhang <jingzhangos@google.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 02/10] KVM: arm64: nv: Don't WARN on an invalid
 VTCR_EL2
Message-ID: <axlspLQZA3gJQd61@gremlin>
References: <20260928152507.2116110-1-fuad.tabba@linux.dev>
 <20260928152507.2116110-3-fuad.tabba@linux.dev>
 <axlmAlb8ILqZKDph@gremlin>
 <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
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
In-Reply-To: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>

On Wed, Dec 09, 2026 at 02:52:48PM +0000, Fuad Tabba wrote:
> Hi Lorenzo,
>
> On Wed, 09 Dec 2026 14:40:56 +0000, "Lorenzo Stoakes (ARM)"
> <ljs@kernel.org> wrote:
> [...]
> > I think Mark said he wanted you to split this up, but since this is easily
> > repro, could you possibly prioritise this one and send it out separately as
> > a single fixup at least to address this since it's quite easily repro?
> >
> > Feel free to add:
> >
> > Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> >
> > To it.
>
> Thanks a lot for testing this and for the review. I'll send this patch
> on its own soon, and the rest of the series in the next cycle.

Great thanks! :)

>
> Cheers,
> /fuad

--
Cheers, Lorenzo
