Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882478;
	b=k98x1bhRfX4150bB5yxez9/PRoRPhEG7TOVo7nh8EJRd+ggQ6Uk9knncOrnqIuObixSt
	 EovSsfOiCFjRgqkL5A0WBqb3Obqs8Ppr2p18KaadWbH1/skyfJsgkyJtuyzBoUGHMvzPY
	 fYk8hAN/ShFlfxj0rLLy43i+I/5InR3s/fLEs/0amL7VF6DmOu8f+SE3BT7uA5hTMw0Mk
	 proQkec0Ob737umlqGjPCkPU/hTO+brv6npzSVHOdNS8tkGo4qnpxWI98fzols3+otsVb
	 fTGC864gsLBjg1tSNVu+uSFXJN1gjKhxNc3zCX7K3zUq39Sx6SmXYxGfyKqfbuNkApA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
	b=yIfata8AR26GSZ9LrxcknXliFkGIScZ3eDEb1hcrBdp5z/HjYIzeDqJzaQCPPDoXkfXJ
	 1N2SjysjjV37WWs+x90wFiXvju0XqakRK5Kse/K6BcxIryOxR6tDyDXdJZNnRSR35wVd4
	 4bN2qtdpDRVdaRFwmtRJrJQGKmK7ISbLeI3WUewDPVMEW3vii+N+8bcpNNSh9XdWcT3BJ
	 yzeGxhG4+NwCjI7v9ArKsojSBjRiHdveBC80SJbbqRFCBRqqONY0YKh9PR+05lpIi5egC
	 iptOeRPJTCknphJO5GdUSwJfFqlz9rI3fXth6PAdhoEPynT59xLgr5E140s44Rik3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw+z3u2l;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83236606A336
	for <kvmarm@lists.linux.dev>; Mon, 21 Dec 2026 19:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83236606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw+z3u2l
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-953020da262so236876585a.2
        for <kvmarm@lists.linux.dev>; Mon, 21 Dec 2026 11:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797882476; x=1798487276; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=nw+z3u2lRDa2O+SnVH09qq77cfVVPQN720874OSFJmTHdmtm15r8wGxSVdE+ZEB0XA
         eUuNZdCixqq74tSmwahRUgFNCKo8NxhAaLzIs3uAumtzwS/Pr4AIsntJ2LocbI3R6/dS
         MQ0mAOqpHhMFaOQOistihl0nZuJRV5KIfpyT6EncsH3U2oUOkvhNTAwm3CrlH9pBGTUi
         OsOG7wTqgN1nFyiN8C+vffK4gBN3iXNfrdZaQAMVRwV8+Vw7TdmsyOmBnBQPr1QR6h5c
         JL3dMV1zF8QcqfGInnwx86LBZQko0HNPiR8NnQQw7ZD0rAl+qBjOh/Q4ym3IO35uLULT
         OX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882476; x=1798487276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=Z/rGC8WARwV7HnxXAKJMuqaZL4RJzv/KQG5/JyON7w0zJsMbOWS9yrvV94zVH6+Dig
         rJF90+W/GHwBwjzdDby71q1y4T6JQU5UOY6r1hmwSE2M2KOyi12TtlibVknkkvojcGGO
         o4q3L3adUzTSVq1oJ0+2dwLw3J+7c3lKZTmnWx2XsC5ZLMYGXYfvC0zJGrvflbq/imiQ
         nGZQehaQ9GeAU54e44YiJamf2C6wsXnKb6BUhpOaJztRCfpcd88GZIOwPjDtOAM4tjtl
         9jjgniHfKRAly9J6pN+toAWJikukR/iFGvoKsJsBZ4t0z0Wj0yGCZ0k1m5lXcC+//PUU
         lOdw==
X-Forwarded-Encrypted: i=1; AL+hErE7mddJMy0U3zkY6BD6BeQS5m2lvWf1pDoBwPws91zWhDdN04xktlzUH5fFEe86hfXgx+nLNZU=@lists.linux.dev
X-Gm-Message-State: AB4q+uG9eLxMDWI3lZAYY1TP8i7cLG071eqFZ9rRuptOMXMejY00TCzV
	PX5bor2IXV/19DFBSYB2WOYq6mKBzcfdIPg8mIpjrdb66rNwoDenBqMISoBBF/KFpdA=
X-Gm-Gg: AZFdTZdZ/bdqJYvLWqOzVIQTxXUNHeViHs1o5LuXFFTidTJX6ifU8IRMg1b9HxCKUJS
	l6bYXw7A6+swI/l/2AvTpvYnAHfEQCTgsWUuo/Elzsbs3amo4wBUy3b7xnkd/UCvL0cuUZH1mTJ
	CvWPYynyFWWCrDVgAVUct9xzff1nbJXjIbqubHvj2OopHoKkImifxVXtbIMFgQzxseR2PhTLhJ5
	7mI+K3RGyMOeF+fymLmIr6VzxiiPmgcuQ/E9m2bMZCbsU1EogtpmUwIXKieRzmplEOnEoepyhUS
	fWXpI4ds8F/ToL13790wSRP/iGwU7+6xsojWWBMXz0GKjVduwzRpYy+q1Ja/qq2IFN1pizhABlZ
	s4P2SK0ronMLVld1+2ph2NfABkTxU4b11jpmcJnKbaZDc/2OBV5nqYRDL6xKAn/yiJgcnxnLdS+
	5qKziERw7+1F66dEkKrL+imDDaAzVIqmE/RdYJEdyzq0koY2GPVmx+BsHqVhDBpmr30e4VviY6d
	H7D7lT/yPlOMMyL4Tzt5YdJiCLtRb4CcbXtC+cht8Ogss/pabbbt49k1lyf3EtjJmtISkxE0P3r
	QdZpwhwYID4e3MgwbtUkFn5/pR5lye4bGYTdN28HM3DlXgRl5Dp7lxonWOsnGOOeIbQHc8W/Syc
	nbWTkI3vyLTAXpKGgWmg4b0Ev2zgC6y4=
X-Received: by 2002:a05:620a:44cc:b0:955:7112:6f8 with SMTP id af79cd13be357-95571121151mr329571385a.71.1797882476362;
        Mon, 21 Dec 2026 11:47:56 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm626413585a.13.2026.12.21.11.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:47:55 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjMR-00000001OJT-1BBs;
	Mon, 21 Dec 2026 15:47:55 -0400
Date: Mon, 21 Dec 2026 15:47:55 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
Message-ID: <20261221194755.GF134039@ziepe.ca>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
 <yq5av74rj4gm.fsf@kernel.org>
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
In-Reply-To: <yq5av74rj4gm.fsf@kernel.org>

On Thu, Dec 17, 2026 at 09:15:45PM +0530, Aneesh Kumar K.V wrote:
> "David Hildenbrand (Arm)" <david@kernel.org> writes:
> 
> > On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> >> 
> 
>  [ ... 300 lines skipped ... ] 
> 
> >>  mm/Makefile                                   |   1 +
> >>  mm/cc_shared.c                                | 245 ++++++++++++++++++
> >
> > Looking at the diff ... this feels misplaced in core-mm.
> >
> > As discussed off-list, it's just a coco-specific wrapper around the basic page
> > allocator interface.
> >
> > Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> > not doable, something new in virt/coco ?
> >
> > Long story short: I don't think core-mm should be involved in this :)
> 
> How about moving the allocator code to drivers/virt/coco/page_alloc.c?

It seems weird to put an allocator that alot of built in code will use in a
drivers/ directory..

So I'd go to virt/lib/ probably

Jason
