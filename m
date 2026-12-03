Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312414;
	b=Hn40kCDGJ0C4ocWcJ3k42NxE5WjI114ax89mmuFGR+HdL5u560t4ZuGsHppZM7UIdgyz
	 FK604h3Q4reJtdMIqvIBdK6sQUqz90vKBt7H+ctPb7y2cdWoGYgLpsqW/dm7s1bZceh9U
	 hqd6RssML2bJznGz0NUWqZzK2kbRD607vsGZ9b/O56c0835JgULaPwpiRjLOpr65kjB96
	 JHcXUxDGroWLKIm1VqNz9o7zP1GHVF9IdNvPU7xuem2R/xkGcx3z12piqSZ6UrdAG+R0T
	 s1S4CtF6i8VgHorkvKtjcmGKr095BXa3BFUK4S+HFLJXnCiiQ93fk4fKFHyudqFut9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
	b=UDwu6jAbM5utQuQD3sy3S/bWxgoLItzKCfmaDBb/R3imf42zCXY9oi4HbWDxcFDB3YzB
	 UnCuTOW5Sf3Qyhf9zGYqZlZdRn6lamYREp8Qqlq+673sUR6K38ZXTOU6EpN5kkVuR6zF+
	 n2UcaqGOBd9vzIPUj01XmvyYb+AZTzxgllAwxGCcfW7LRM1z6R16pFSjfHYb7rhPqaE6j
	 ooRnYn2Es/IjW96g+fnahPUiy1FfWQhQHiEF7XZs/20pX8Kw0jxIpUVEDa5Xbh0+1zT1j
	 QGTT3TgjeOBHzBQ/YBaMSj/aqG83mmztuD1WvlCIXSBXJMMDA72Vpcu6LSCGx+gOL+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=D4OG6NwZ;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B934C606A330
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B934C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=D4OG6NwZ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15dd124bbe7so384123c88.1
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312413; x=1796917213; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=D4OG6NwZatMRVB1wt+RCsx1yDBFwvD5DU+DvBr5atvxtRi8TktJdj+jwA5rx5LYs8o
         Ex8eLWgAT305Hks5n6b0H3WA7+d2cTh6cWE5HDZC+so1kJSiTXoPnsFsNwU871pAzzTk
         3ZttTGtfOh7z4PUWxaN0sNpD7z3I5fxBt0USusImcRJTpLVZurXK4iDnnadm4DV0q28R
         4na+O2YZXdzo7Llx31vOh/WZ71qkDtq9g2EYeNdisCMand1E9C2dstkXLi5GduQg5dhO
         J9Edje2HDmDKbHeweE5m3B+6FaYEeDxJOrV5tsUDNiLzD2Ycwgnzs7rX5HVQAM7kyd1h
         5tjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312413; x=1796917213;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=G4KOCjMeapadbW8aat/dsvekIxTOM07wS288ZFI9I8IRxQEquJOm3yHz7n7/CFr92A
         T1jKIIzZWYxBAOlvQmLA7Ah0YNgidLTd5ntvLB/Gs/DAfWPX3u9wZNRV+FIQRg3FdXUN
         /Ok2H3h3dtoOc+AlvIDBSbqMN6mWlTKpwTnYzbNrCvUbKWYcghO5Qv7mXAExIIJLsrZn
         6yYyuXj02AftZu7h78Xe9Q3wAFZEiM11mJoZP9hGPnr7qQW83oFwFbEEh3djb8RchVND
         6+M93nYZ49bZrKV3ie50e8yWSYbO6/FqFB/3wtofvnPbFK6+VgqZy1QAfMzBXpixEjIR
         aMcg==
X-Forwarded-Encrypted: i=1; AL+hErGBLA7vDSSpVLn4qdnP2psRhtm234qD1b7C04Y9catoBO5Kv9x4CRSlVFz/GKc6jpdxkmc6dC0=@lists.linux.dev
X-Gm-Message-State: APuU4Z/kEe2iYZY2/Ztbv5rtyjhYRJnhzIJeP4xWq9p/1vlaA+hx6hIn
	51d9ekxCLHcz1SKeUQl+mS1X/KlmvqvEJGBLsrlm4OOpUC+2oWzvhxhfm/fdi7mTq/I=
X-Gm-Gg: AZFdTZf1j99qatjpuz+nUYwKeVXCjf2lYfJ/UJMeZEu8u70UE+C4Pl6o9x4TDIEpYWQ
	k4CMaloOWSIxylxV8rmJYuPsi+kae610pEiNW+0C6WUUAXEDqgJgFFYelv84RihPdYS1lofbwWp
	k4/LohVFfbi0x+NRWeh2ZA/d7vsy56NkqXr4TKnb1C6EMe5E0l1cuENHqrGjfC4/+0cchYZVJzI
	lSpofU8eUqVM/KEdQ67TZjA/+W4XdDGmpgfuwUFPbpsSk0dfrMCt1/vZNQQ0IwsLIjncBeGUipK
	MeMLHpJ+1RLZC/aiNhTsd9OVQo06c5l/LnEMSvydi5P3hT9RcCkYQyZXh4miaV1yigHS8Ut5k9f
	SCfZ+dcWLluvo9BDtka4wW4Pz5C/9nAhmH18xBhQpMa2O6Uab5SKPyglLBxqrh1Sf23qC3bztmY
	qHhCyDSosKgjzwDeMnOq5+rHLPCR10ZRuRRyFlrtj+zwSECYCfYJjjvSJnsEWmdvTXVgpGbEZ2K
	RrdKWx+oA6rHz7SWHnNjjWp0x1zq4GytIWvzI0BR/djZxJUSWmhiofAVE2b/xPFugE5tOiEJwi3
	zB4=
X-Received: by 2002:a05:701a:cc88:20b0:13e:5a50:1e17 with SMTP id a92af1059eb24-1b556823ad5mr42325146c88.3.1796312412690;
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm106608064c88.10.2026.12.03.07.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8up-00000006liy-1Iqj;
	Thu, 03 Dec 2026 11:40:11 -0400
Date: Thu, 3 Dec 2026 11:40:11 -0400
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
Message-ID: <20261203154011.GB1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <yq5acxri2z11.fsf@kernel.org>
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
In-Reply-To: <yq5acxri2z11.fsf@kernel.org>

On Thu, Dec 03, 2026 at 08:26:42PM +0530, Aneesh Kumar K.V wrote:

> Rather than passing an explicit alignment value through the call chain,
> I thought it was clearer to pass the DMA attribute and derive the
> required alignment where we check the CMA limit.

I think that is broadly right, but you should not be seperating the
cc_make_shared() from the allocator, if the attrs is pushed down then
the actual allocator function eventually called should be a shared
version that returns shared memory.

And then of course that ultimate allocator function will do all the
alignment adjustments internally.

That is a much better justification for passing attrs further through
the API, IMHO, because it is about calling the right kind of
*alloctor* not applying some weird alignment adjustment.

Jason
