Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909843;
	b=y9W7cNvUBOCdysPWo/Llhh9JFtdnARKNqUna3NXPhdjNL0dQ2gnBFCwU4RvXl4fFrJq2
	 1xjfVytV5xXj5SIeyAHYcEJ5H9nRnMETT8MllTSn8k2li2N5hgAvrEFmDvdJtBkPsj0kM
	 DFnXGGuISWMwUhXWCCQYGprhgcRVqO0DNdTThx4pOFhwBP4b8kow4VcyVpTrfYc+G2uB8
	 KQy5M/aQWrY/4lxw7+uHpqkTpdlr/4yfF3HYKFEwjhWOjX45OpkXhRx3azL9SGjAVBy7r
	 H/BJJhU7vqV4D5N6nbqwvBhKSMItqj7Mwvvj1V6ztYX07StaKK7+RKCTaYCoEu6FEkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vLeM6Q4y+wKaiMm06Kiufszfh2NqM8bjRgzJK8Yc38k=;
	b=XgK7+RjmHFS4wcSqL0/a66YUuBffL/Wmig+tg0u9VDlycfmlyDVUlzi+DpdvQDugiEB+
	 VDxqoB73cCi4yTcuf8BBL6cCJqYt6TKg5LifekWMg0icwYbNjhy2I6TNCY5nqokNOmNak
	 XBxNemCsjuevLvgqNjbX92X2I6GvmXA3vAnFQs3pIm6ALgScW+XESD03Rqjskt0XL2kd3
	 8G4OQET1Eb+LD6veBGELtM9X4Gm4G5MvywQhzk0oiKw81xqcSvnNldxvV2EcqU5aw5sDo
	 pZC+Op6QxxlDwECtGEIxmIKMcqxM60D0Ceu/jsGH5lx8m+KJq+DIZ+dZMsVb0Nlazow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=uAeAZT9q;
	arc=none smtp.remote-ip=139.138.36.223
Received: from esa9.hc1455-7.c3s2.iphmx.com (esa9.hc1455-7.c3s2.iphmx.com [139.138.36.223])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FCC606A32D;
	Thu, 10 Dec 2026 13:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FCC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=uAeAZT9q
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796909842; x=1828445842;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lzcMGhZDvqbA/VbW/fFtjkDowS09U/4wMqpna0KJ4MA=;
  b=uAeAZT9qHyWUDLw3qITMdJKtohI6Yaoa5u5w+M9tss1lolSdnL+Zl95O
   XJNGydPZ8cjEBI1+kDCc7Aqg03aNPnd0CZVad0vJs3MO53/y2+C2bCAWV
   0vzQNG7Uzf019JrjxQqPokNfZmd/o6DG6zNOyeOuXOzy4kZ8rCA9iFywQ
   0QVf5SN+IVck0LMjr5O3FmZZ0ivQB3/++oeEFdigkG7tcNpy49PO4GfLk
   gzBqFfDVaaNn1fMfBqx3+T4cWMEmnVqLOf12L7jas6q+LmOXjgqzxa93X
   sFAvDXYcq2tSriNLIg/eQnZLuAVhDmYcHePrso/aKfAseRySPkh5ECEPq
   A==;
X-CSE-ConnectionGUID: 6d6/TjePSjKUSPdKn6dYkg==
X-CSE-MsgGUID: M72c3kfDTvW4AP6JNuEE+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="252513014"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="252513014"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa9.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:37:15 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 86115C023E9;
	Thu, 10 Dec 2026 13:37:15 +0000 (UTC)
Received: from az2nlsmom3.fujitsu.com (unknown [10.150.26.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id 3E8281400603;
	Thu, 10 Dec 2026 13:37:15 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2nlsmom3.fujitsu.com (Postfix) with SMTP id C7BCA101BB44;
	Thu, 10 Dec 2026 13:37:06 +0000 (UTC)
Date: Thu, 10 Dec 2026 22:37:05 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 02/11] KVM: arm64: Pass range filter to
 stage2_unmap_range
Message-ID: <axqqzbV58WD5HCTg@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-3-steven.price@arm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210110722.31693-3-steven.price@arm.com>

On 12/10 11:07, Steven Price wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> With the introduction of private memory support, we need to handle
> invalidation requests with filters for a given type. Pass the range
> filter down to the stage-2 unmap operation.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>
