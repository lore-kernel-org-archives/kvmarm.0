Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027869;
	b=ahLjggd4cJ5kMLoRfusR9TAT+T7/jQRS4hzjliu1tdD0Xc0wXvrwC19hfENd1OSc0J4Z
	 OYvFMeT0eVXPxbz+xhhSpLdaOkybERHmQ0YnbLX/UR5WN/xzHP015KSML/aYAScrfD75U
	 XpsgYZO7H6CD8Ke0qCpgCv1YaP45mv38nzL6UMNFay1Cb96TVcNHABuqRM++0Oj/aKZ98
	 WNcGSVn7QhKCEhcZB5gt2wsPDACLC07BxgndplpE0GkqqDRc90ooxOwuKtjLe9NHpTPiW
	 LWgBbdSWleldJQ/O0H5CGrdwkFuVES1/L0sbGSF9OTEBkcnrh6P6jKIOniH3BU8lU6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027869;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jEYIdOMvAFTloE3ts3EQ7J6dicFeRKFOM7AqN32FokM=;
	b=KgzRaMA697Rp/JfyC/Yl39bKNIWOKjP9JVrQmpS5x8cyMf4D42AwzgYf36JOLaR4nbV/
	 HiZysuFspxWf7AQBpD/j0hx2pZqmMHdmveNFIgbJTW5ZiVqth6pfp75YrTy9hh/JLz7He
	 sOQbdamTndX02HKAqSDlmdvV/TedRN9//dn19XbqYe/mqvS19BGJWqz4uFwIngxB5rYFA
	 AIrWtYf7+KVwi8EuoaN3vSIaX+W3I8yxo93OoJVfe8GIDuMSvt9wUxxbztJ/BgofKg3Zo
	 54Wpn1EQYj9J8Zmet8NHlbeI349UInF/FPD35HxjB9oTgbh4/41jkkVeQPgQJGEYWCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDImeCO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E694606A31A;
	Fri, 11 Dec 2026 22:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDImeCO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FC991F01562;
	Fri, 11 Dec 2026 22:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027869;
	bh=jEYIdOMvAFTloE3ts3EQ7J6dicFeRKFOM7AqN32FokM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KDImeCO6Qyq4BEUNf3/iWMlvfaeTe4vYd5ZgGToaV/lghyEkD31LTk+X3Be0nhq05
	 pyxx3aQxbfAvJTw1MqV18aWUqVDFZYfjTzs11HKMJ6Z2PBMrjyVllfNw6tMi5aOa0T
	 MXXRIGb+X8OHCWUT8yMyTfBB9tCWZ206+HOkAc23sPl5sJEVnwac7WL9MocEkWBiSJ
	 AggOIiXVK+ntfst0l2EUELcgrrUboGE9KmA8ZK85Rd221HlGNNz1cCXUFo7Dh8p0/V
	 oMJd5oJS71QuCK8grAvGGfCIWyUDFPsBSo4RuDtlFrqJxUzCqNbPAWsPfUfFofDwWj
	 mmFx7rNCfvMpg==
Date: Fri, 11 Dec 2026 22:24:21 +0000
From: Will Deacon <will@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <axx4FRMNEwMseO3Q@willie-the-truck>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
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
In-Reply-To: <axpsPsUK67f2h7HA@google.com>

On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > on the page and donating it to the guest. For a page in CMA or
> > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > holds its pin on the same folio, the migration fails and
> > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > That vCPU's KVM_RUN then fails.
> > 
> > Rather than return to the guest to take the fault again, which would
> > repeat for as long as something else holds a reference to the page,
> > retry the call once under the mmap write lock. Other vCPUs make the call
> > under the mmap read lock, so they are kept out of pin_user_pages()
> > during the retry. A second -ENOMEM fails KVM_RUN as before.
> 
> It feels like we might as well take the write lock directly? The hypervisor
> abort path is serialized anyway.

Is it? It really shouldn't be, so I'd rather fix that than make it worse.
Which serialisation are you referring to?

> Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> solution either?

Yes, I think that's a better fix. If the VMM tries to map pinned memory
into a protected guest (e.g. Fuad's pipe example), then the vCPU is going
to stop making progress when it tries to fault it in, but that's on the
VMM and the system itself is fine.

Will
