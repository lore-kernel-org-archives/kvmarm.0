Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893765;
	b=IcTCDt7L17iHm9A/GKSAGL7sCQ0OhaZRioqatGyvWVQButWi2bZIU82XQVq04BRIb53d
	 YUh2jfRXPeGsBLQuo7RPhxnI9lGzfeRkGUALsDwoSFSpwyW/eOVmSU06FF8+L0DM0Jsye
	 9RiQB2DvzH8dLdY51THTvMLsQZ9Y7VMX7XUdKvDrdQ/4KmOWuied+0Pqz3PB6tddh9xi8
	 EXAamoq+5HucwU/OdhJlqMQTE80u5wQe2ZvIXPnlQtNYQ3Lu65CUsXrfUZubGa27co5OH
	 IQEQEi9oQSwob+NUP5vnCoo6NdCJ2R6gdclAHQqnKo41V3nn+EFF6wcYY4WcNb8/1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dvhPo9Rz2XRj3/E2MzkGS8cx2ojKZGGCqnR/0iyJOVk=;
	b=sneYOWcAT0FDLx+v7seBYrjKlINzhBHHZrAqqgiZdQqIvJqADmQj8bbB9amBQb2REVdY
	 UiBztjoZw4XuoNTnbYmcG48Q8MOvZaB+cA2mKGPD5jbupklgPwZKT16l6G0HaKfZGtlvF
	 km3yf8SIqX2OHNPLtZH69r1h93zJqY0tv0C3eAYlJp2miHxCseY4HPKwaPO9MufOreWih
	 zO4QMd6aKekilxtQnPOIknyiKzHlkFTrTVE3+MM1ybpjO9dpLyilICVa1h6XlR3QJxxTE
	 pq/E5Agt+o07WS0K6k9A4HtmDGLOgd0XY5Y9pQ/dVVKNQ7LP8Qg03uxSIDANQPBkxCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g2Mdnt8m;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC600606A327
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 09:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC600606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g2Mdnt8m
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so12276125e9.3
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 01:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796893763; x=1797498563; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dvhPo9Rz2XRj3/E2MzkGS8cx2ojKZGGCqnR/0iyJOVk=;
        b=g2Mdnt8muKISxgYjVOScYPiUbUQFeCEMh539Zen/1SoIf12MH1Uz4McRI9FhkRZL69
         9sup1hmm4pYHM7d3ROyr2Dotva2cdXPK95cU4bIQSbUWqIgVw2NA1IGjupn4fXzRFl6I
         4X4Kqh29fN2qYo8zn576+HXYA/Yym5khB7X5Yn2K7h5x6STRGxN6ItLVmlqXkG+iu9su
         /Qe+IKLfY3BjnMqfOjqwtwzGE38vZ0NbfUJjauMgzJc1INf6EUA4C1B+6ukowsClR2Ia
         cXdTRWSoyHrSV0DxdepI2sqlfWhfoCU2SD7785JW/az8AJEScax/H7wW+0qVUJCnDZtP
         4YPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893763; x=1797498563;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dvhPo9Rz2XRj3/E2MzkGS8cx2ojKZGGCqnR/0iyJOVk=;
        b=tXerOQV1IeqKPmRmbulSfTC22ADzI1sMDUjxU+OmBHCY8dVKQ8sSxlR7Nw7dTxjS+Q
         zyXXSFAKc77JU3AqsGiaAYrJz8RzSWytOzbJnh9bzshRg5c4hZsqzcDT1Xu6U1NWcTI2
         87BrWeA1T+/JhVpMwLWZUSOdAYis6qORrOoKhioVd05ScW7v2R9BR+FdpD37T7agkbFy
         jDFz7jTIaZKh8jt6iMW9vmAem6uDBbohZ+HPS/LEDtmPkIC32uW5yFFwNNkjFnbvJG6s
         4mTyAC4ovQj+x9/ZAi8bCp0wModu7pNgQRM/VSLK/8++APQXmJ0/yuOHWXYrrrJtNIYL
         8T/g==
X-Forwarded-Encrypted: i=1; AL+hErGZKJt+OvpKPd4G34iSmRcyKgqNU27UY2/p2txOYs1jacnh3cTEgQkg8yNflYPbkLohhVq3ZRQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+G/aV3X6f/lN4g+FRRz0gGnJdolIiDLMX5MLNZLg8ols7IYtoA
	Vk88ywvczPlM/vHtIumY92LMAeqHJPAo2LVTtQgRAXPXAEpJOF+piP8s+ikWXwfXFQ==
X-Gm-Gg: AZFdTZdLWNFwFr54LmABdYDG90hsm6qZGi/Cy9jqlcQ+0Dvxbr6Lzt55z410B6fQqc0
	v9V14IeSmlWmPfN5ztMvNglNrAtM7ZYGWn2wUXCpEr4Zzv5cBuV+2+jyAJoDDXgtkox9GHy2Lqc
	J/nqTeijLEnFk8MI6Fez1FguLH6OwoV4snk4CqlaUwgUxjZopcbiElDlSGD7HB+k+a2i38FOeXK
	eRSJfMhZTo7XKoe4D63jdorgfcyF/7FlaiQIfAZFHBTJndZMk84TFwZT0x+P44pJ+0dcZcsQZ7s
	xgh5cIpFe1Bvn/6jrQ1sNbY1FEsz2PB94uJZk1mRv0q2ILXQgGZl0ybPdTS2isVDb3fBmiVedRL
	d6LPnCtGjMH9MZ/l3A1M8KAoj/d+7bsm57iJT5h894/h7zBXUgtOgoz8yVJzh7aK0NF8mORSZ7G
	ptW4X35/M4jJigyk+GkHCh1h1fll45+/J6dsp8j24Be2qkr7cJFeNGfViZxV0NFzZ6glqYAjW04
	S+ad53I/py0UOHgmMRpM/+lhWzYDdNJQHvAAMMTOnpNZsAwK62932Hd8NqkEOTsyJX76cgc6i7F
	+BIDfkHqIaiwaBbZHnyZGJs72neog89x3ih3Dc6F7H1r3d0YTGCN7qaBNnk56JeYbcRKKhnnU29
	hdIY2E0ffbi6W5Uz0VptelXF8DcVYeTbsBta6K+WqAO8=
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr99295575e9.34.1796893762857;
        Thu, 10 Dec 2026 01:09:22 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm37314245e9.13.2026.12.10.01.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:09:21 -0800 (PST)
Date: Thu, 10 Dec 2026 09:09:18 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <axpsPsUK67f2h7HA@google.com>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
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
In-Reply-To: <20261209082612.248647-1-fuad.tabba@linux.dev>

On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> on the page and donating it to the guest. For a page in CMA or
> ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> drops the pin to do so. However, if another vCPU's pin_user_pages()
> holds its pin on the same folio, the migration fails and
> pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> That vCPU's KVM_RUN then fails.
> 
> Rather than return to the guest to take the fault again, which would
> repeat for as long as something else holds a reference to the page,
> retry the call once under the mmap write lock. Other vCPUs make the call
> under the mmap read lock, so they are kept out of pin_user_pages()
> during the retry. A second -ENOMEM fails KVM_RUN as before.

It feels like we might as well take the write lock directly? The hypervisor
abort path is serialized anyway.

Alternatively, I am not sure I understand why return -EAGAIN isn't a good
solution either?

-- 
Vincent

> 
> Fixes: ea03466e806fe ("KVM: arm64: Handle aborts from protected VMs")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
> 
> Notes:
>     Reproduced on v7.4-rc3 with QEMU, by having two vCPUs of a protected
>     VM touch the same CMA page. With a 10ms sleep at the start of
>     migrate_longterm_unpinnable_folios() it fails in every run, and
>     with this patch it passes. Lockdep is quiet when every pin is made
>     under the mmap write lock.
>     
>     GUP returns -ENOMEM whenever a migration fails, even when a retry
>     would succeed, which Will pointed out [1].
>     
>     The retry could instead take a new per-VM rw_semaphore for write,
>     which the first call takes for read. That wouldn't block the other
>     users of the mm.
>     
>     [1] https://lore.kernel.org/all/aMAR1A1CidQrIFEW@willie-the-truck/
> 
>  arch/arm64/kvm/mmu.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db73..7d59cb2f42a11 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1871,6 +1871,16 @@ static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
>  	ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
>  	mmap_read_unlock(mm);
>  
> +	if (ret == -ENOMEM) {
> +		/*
> +		 * GUP can't migrate a folio for a long-term pin while another
> +		 * vCPU is in pin_user_pages() on it, so keep the others out.
> +		 */
> +		mmap_write_lock(mm);
> +		ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
> +		mmap_write_unlock(mm);
> +	}
> +
>  	if (ret == -EHWPOISON) {
>  		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
>  		ret = 0;
> 
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> -- 
> 2.47.3
> 
