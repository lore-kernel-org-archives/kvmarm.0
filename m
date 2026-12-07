Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660014;
	b=Vc2/yMsUeooN4I51CPTgtqk4lu43wbkia7W4VW6FrHxrMGhETPmE4SddfPho6hgRjDfJ
	 Nq1TvYUuouK1hUTupXS6nFa6N00X8avmP04eGzjCteUwe5J36PLG+lnnv60erou+Cgojc
	 mDX4e9FCsa/efPNJ7/41+i8x3RBkApRPWdDA1the4sqVra6sbfsTfsN/0PiSiKVTRm5Qz
	 PIoe1fjtXT/KhXEo99dLeq9h6p3TKp5eQLUNME2GAFBA6/pYccCVRaYvj+Ra41ii7ljCY
	 5nfIxNMPX4iOhu5VcKbq5L8jnb+HDWTiOt/jo/tDxgXRc+WKCLecquwSxfjHUZgCsZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
	b=dtoVLuE0tFS2MeqeDL7WF510OmCsCrVtSnLMkFqrZ0G6ifk+TCjlIfSXJBtR2YER70Tk
	 o4B+t06v5TUCO33HKjzzorVEFqpMeHOabE9BgqO3Tcwb3K33usKQ+JEsbbdL8aT6cwlhJ
	 9ZKrvgte8+NFvg4edfu8gkUSLjE8opv6PRhVq2m1MAvfvRJohNfA585OFCpEPFra0Ep4l
	 DXbF/PGawHb8iKFn3rDyU3SgtMsvnC1dFc/2etj7rLOSSqb1oOPgAztEZvTKr6QLAJAxD
	 EN4j41s/0aZiWeoAroVE1c9wl+Cq8FrbYE3HiQEArp4/OnMkdEsB7ZPZIt0ZwWHIGSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=foTKaSGL;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DFD606A684
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 16:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DFD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=foTKaSGL
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53639b8903bso39277891cf.0
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 08:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660013; x=1797264813; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=foTKaSGLkh5ge+DwlHGCiAYUbZwE/6+oQh97CEPtblqR6wlW6Tg2rWeP2DYh9PWomX
         6bk7P8MGoetF5Ec47BoRAy4DfFl7sXSHUR6R1aQpYtZrZcWpdmqbVThEc6HdbknqBHEl
         gc4czceE+FIgulaB/7kio86lIFo1NRJP41TrXHZ3j4ANEtKnSe287cmh3WIcxarBcYaJ
         zqSyyfqK2BbVouWcagGO7kMt459jN5RYWJVpzgtpt9P3q7+vRNqRMiz5Awx0DVlZP+gH
         6UQrxCPdIJqolbe7MDYLg+Y/mNoAWZJqwyKFYayH/za8J57p+UokZkBjoPPem2qTwmB0
         h1OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660013; x=1797264813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=COPHUILGrkWERkNr5UIGYEDRAQVts7Zy8Exs+T2NO0F3zoQJVrIVRhoiDyIckDOzMv
         +IH0UhACMqYQnuorWsG8cE9arvtAovZNHML1rD9vmjMUBv0XqKgfXz9fZrAQJjkmJLgc
         FJlFDVpr25odWJh77ShVMDgdOEHAX+Ic5lAz7V+msQoiLHA+M2p/u0XSBL4bznFUmQY5
         uZRJQ/jWjR3KU3rRwFch6yCCvv7WTIC8+IYIsKDNddah40d7aBU6gHuHI32z/uSCXa/p
         7D5OpdJelnuhlBqxm7SVDQosKlKMKgsppWouNuNQE3fmjzQuYR52G91pPElQSUlG6kB4
         nBJA==
X-Forwarded-Encrypted: i=1; AL+hErHmBGthxf+KpKVPebK5G9gW69aQRXaRop521qNXtsYw5DwO/zTkvto43eE/SICxyqwAqZfiYf8=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Dp+mJNEcLD0tJtWeKLMDZhfQr01VZ8EE3ZgHILMPysBldQTMl
	NdFSgzgqJ+eePV0rCNLw2Tx/wE0mqRNsN8r3lXuGI9/Yig65e86LFRZbms0lE70pPp0=
X-Gm-Gg: AZFdTZd5WawdCmtT6z37zR9elxYOqYXT2r88Trb70hRoQFDuqH+ogvW8MWaULzDHZTR
	y6KEvteVrCdtmkljhQQcy1IRPt8qGttWCv5g1yMKC4v3FQ5TAt5PRSdWyqfh6ZjLOk6aZwcunOW
	2wVhc+V+xGxe1hNBSACfrmyZdp3ADK+tZH0tu4324Io+SbO8HWRq54Bz1XtfOTx0pJvuz+Ri4Uq
	To2sFZcttOCIrv/5MS256YObI9LmMcXMSrPBE07x4uUAnOgr/nVLSi0KHg0rzqzLASMkdUSXObW
	SiNfZL1sfwxAz5RyH8pDTVPCidK/lIhy/Y7LRvOznB+gYeHj4UH6/412ltrfQBj4Qa+QTF7kdJh
	KDzAXL7uCyvvlcARSZOKCU2JKN5qU2SyGXtlZAL1PrL2J4VtUdiuCTyIvqJYuEzkQOeCr6qPayl
	9mcmlB8m6ptWzSO+ptR3Wj8amp8fQz2dxzrlSxV8JjI9+3XmZEaHUz0KfM9e6T6b76xj1nE6GBm
	peygg0w07lYYel9o0CokUk2GIljWFp5TfppDmKRMVKMsVQhJsyFCQyLsb3ORk4BtI2H0nXJuSq4
	jQrEdQY5sc1XpRj2h0lihJg=
X-Received: by 2002:ac8:5cc8:0:b0:535:22e8:2fd3 with SMTP id d75a77b69052e-55e282568a1mr199551851cf.10.1796660013195;
        Mon, 07 Dec 2026 08:13:33 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057e490sm95177576d6.20.2026.12.07.08.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:13:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabLH-00000000Lt8-3iuL;
	Mon, 07 Dec 2026 12:13:31 -0400
Date: Mon, 7 Dec 2026 12:13:31 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261207161331.GO1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
 <20261207133015.GL1074888@ziepe.ca>
 <yq5a7bhlt750.fsf@kernel.org>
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
In-Reply-To: <yq5a7bhlt750.fsf@kernel.org>

On Mon, Dec 07, 2026 at 09:28:19PM +0530, Aneesh Kumar K.V wrote:

> If we replace the buddy fallback with alloc_cc_shared(), the shared
> free path would conceptually become:
> 
> 	cma = find_cma_area_for_page(dev, page);
> 	if (cma) {
> 		if (cc_shared_round_size(size, &size))
> 			return;
> 
> 		if (cc_make_private(page_address(page), size))
> 			return;
> 
> 		cma_release(cma, page, size >> PAGE_SHIFT);
> 	} else {
> 		free_cc_shared(page_address(page));
> 	}
> 
> Here, find_cma_area_for_page() determines whether the memory was
> allocated from a CMA area, allowing us to compute the correct size for
> cc_make_private() before calling cma_release().

It should be cma_release_shared() and it should have the same API and
do the find_cma_area_for_page() internally so you keep the same flow.

Again the overall point was to move the manipulation of the
shared/private into the allocator functions.

Hacking shared/privates into the DMA API is only because we didn't
make proper entry points for CMA.

Jason
