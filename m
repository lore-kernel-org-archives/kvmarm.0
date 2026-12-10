Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894073;
	b=oeKrMndoXfsU3q5JZVhm3N8qnFajGvY6VKNpr/+D7vJICNPMrjvG1OlIGkCjS7xtw7aE
	 9ZbRpDKccCkQVrpRkQo6D3BoRpydpfLWUk/d8brrx9BgkX0sULiuPOqhqUQWPFL0GAbf4
	 YPUjXS0uyIcskgrjyEfuKHvIWkdkpNQKUkQimUaAxmSqHmybNp+KTirBBo+u+VdOWSZbw
	 i/KwODmusRm0vih0nNggFbH46KODSLkSwoIg7zpSpbFLcXDR9X5DDb0eAyKxI0ka0QrNx
	 YxFjuFaxyonqz9NRA5TKv+idlZQk+jQ8FyvIDUHMjhEY2K5dFGQW2R57uP/g1/acdOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894073;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=413JF4swzkrww0mePxOja+pAMUNKMFyXa1IS1tPC/80=;
	b=OQQXyIAFQJVbb7+czwv6Iy7ej7tcap0Ewcxgto4FWHoxMMd8Sdaz9/ulReRZhOZa1iuz
	 klI7FsIkX2bhPbZzrw+rqU1n5oYNs2fe2AJXW702OVT4doGyoZGmbqNnPjh7bHhCm8loW
	 nOhl1O3k2LS7Jb6vR2udUfro1jWqe3lLuj0Ev5pzUNZptzkLB+osBZLkA2THDWBvPQEbz
	 QyK1GYiTliBQNaah3OJTjeSikcsD7+Uj9Se7rUPyebHwM9TCI1XRXSSNEXdZb52HoZIOf
	 WFQF9C8eo0O2wSoeskQlzZG+OYnmVD8Vdx0Oa7NNK87LI+OTDE81gjmxw+dhvjZv1LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joO4OeKL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37780606A31A;
	Thu, 10 Dec 2026 09:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joO4OeKL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9641F0092B;
	Thu, 10 Dec 2026 09:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894072;
	bh=413JF4swzkrww0mePxOja+pAMUNKMFyXa1IS1tPC/80=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=joO4OeKL1UiyGv1GZ7emYzLV+r/AqtWy5UmPFdlde/tj/qKVZeTlMuNaR2NTyrKYa
	 cC9w7EkJLQ7GKfvt54WcVxdfP1b8UERygGLLnQ33CGiQjXi0Ajsv1F5HNTXBLPxIoU
	 97WIj5ShBy93sc1g3f7I9rnRQxbz2V5YQcEk8rWlsUpw6BA1mcxZaK848+tUQJpNu9
	 eLTLYfBOMBBQuCvUPb/BJ6ptCKOPfjBkzWR2686apdJWrWfLcunW3FdaPD2Wc+zghT
	 +k9bm/AqLCU0tFblleqIG25dp0xT/5mTTLG02qpljeegYaU7XJzZzim3Ni+r/1pfVH
	 OEY/ZXQ6sw+6w==
Date: Thu, 10 Dec 2026 10:14:26 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Zenghui Yu <yuzenghui@huawei.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, maz@kernel.org, tglx@kernel.org,
	radu@rendec.net, sascha.bischoff@arm.com, oupton@kernel.org,
	fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com,
	suzuki.poulose@arm.com, wangzhigang17@huawei.com
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID
 cap with a build-time check
Message-ID: <axptcp8LWUyysHLs@red-moon>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com>
 <axk42VnJmO_C7KY4@red-moon>
 <7a9e2b7a-9539-29be-7d51-41f0431b613f@huawei.com>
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
In-Reply-To: <7a9e2b7a-9539-29be-7d51-41f0431b613f@huawei.com>

On Thu, Dec 10, 2026 at 03:40:56PM +0800, Zenghui Yu wrote:
> Hi Lorenzo,
> 
> On 2026/12/9 19:17, Lorenzo Pieralisi wrote:
> > On Tue, Dec 08, 2026 at 09:09:04PM +0800, Zenghui Yu wrote:
> > > @@ -15,11 +14,22 @@
> > >  #include <linux/irqchip/arm-gic-v5.h>
> > >  
> > >  /*
> > > - * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> > > - * table. Systems supporting only a 1-level IST table aren't expected
> > > - * to require more than 2^12 LPIs. Tweak as required.
> > > + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
> > > + * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
> > > + * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such systems, which
> > > + * aren't expected to require more than 2^12 LPIs. MIN_LPI_ID_BITS is at most 14
> > 
> > You should not mentioned 2^12 because you are making the check generic on the
> > macro value right ?
> > 
> > > + * as per the architecture, so currently the table is at most 256KB (with
> > 
> > Remove "currently" and I think you should also remove "at most 256KB" because
> > that depends on the static defined value.
> > 
> > The current values belong to the commit log, the comment is there to stay
> > and should be clear independently.
> > 
> > Make it generic and explain the reasoning behind it, that's it.
> > 
> > > + * 16-byte ISTEs).
> > > + *
> > > + * On hardware with 2-level IST support, it uses a linear table only when the
> > 
> > s/it uses/the driver opts into/
> > 
> > > + * whole ID space fits in one L2 table. The table is then at most 64KB.
> > 
> > "which is smaller than the size required in the linear table worst case scenario
> > outline above".
> 
> Do you suggest something like:
> 
> /*
>  * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
>  * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
>  * LPI_ID_BITS_LINEAR is the default LPI_ID_BITS for such systems, which aren't
>  * expected to require too many LPIs. MIN_LPI_ID_BITS is at most 14 as per the
>  * architecture.

Replace:

"LPI_ID_BITS_LINEAR is the default LPI_ID_BITS for such systems, which aren't
expected to require too many LPIs."

With:

"LPI_ID_BITS_LINEAR represents the default number of LPI bits for such systems
and it is set as a compile time constant that can be tweaked if needed."

Thanks,
Lorenzo

>  *
>  * On hardware with 2-level IST support, the driver opts into a linear table
>  * only when the whole ID space fits in one L2 table. The table is then at most
>  * 64KB, which is smaller than the size required in the linear table worst case
>  * scenario outlined above.
>  */
> 
> Thanks,
> Zenghui
