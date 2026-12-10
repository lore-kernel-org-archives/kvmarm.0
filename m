Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.61.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911259;
	b=AGB4UPBpWRwgioBm0tSVT29rTSto4YtheM9ci3UvijvezzTe/kLxpBivVudc91rxoVHD
	 sf/2ufDOx/2e/QCf1mCDiS4+cck5dbEcj2H9ssDyad7R3tQC712qUomZ+3rKWWYW6jVrY
	 dQqwQDvr9yKLCZvpJnA05js6oY8yGTXenRvIkYL0Jkh+Tq5C7Sd/nq0d3D6b9affxKMQq
	 NvwXxtiBKJbidxs15XOL7zWS4C3d2c0I1czVLPNdoGCgSDvXgvcXzvccp85C837LzegGc
	 wCd9aNs7j6PKTgjidUb2C+BwPeyh2Xf2tH+5H+qZm8jQnkazME66MfooLCpOTZDksCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911259;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lOzyvmlKLv7LTYskEqOyY7oxWXd4Z71iZefIJajJVNs=;
	b=WmnVtFF4cfAw61aak/lJkXn2Sn3o47JsJL/2+h8sdDChu7e/VvxBAuspJ+uDtDSegOUW
	 9lRt/C+LZqzcBgfHmdAegj9B+CpYcDrt3LrywZfYz+enr+uVYHp05UluUejGGd8+8r2w+
	 e6nFZib/iUZSYAxkYR2Jx74BI+g6XNFTkcYyCmR7VFMJofwxF0kTGK8bGDo4SHfHeO0v/
	 xbbizshVxM2WB2S0VEzW8fi2Av6XiixgloKraVdkIMCaVQNrzxmj/Fh5+EeBcVQWKG/QE
	 GuFfEz5HXC70KHXBTuVP4irq3Bw+1+oZF1gji1osf1bLpYtOQ62nn5Zd65PiBF3S3hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=NskFOFSk;
	arc=none smtp.remote-ip=139.138.61.252
Received: from esa7.hc1455-7.c3s2.iphmx.com (esa7.hc1455-7.c3s2.iphmx.com [139.138.61.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E14606A31A;
	Thu, 10 Dec 2026 14:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=NskFOFSk
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796911257; x=1828447257;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Yhp9gcKChAN6sv9iEIbBxkIP10gDXHwSjQcZoadfmuI=;
  b=NskFOFSk/jr1zxvidGY9uCmv4QZaPvRe7QDpPUgNGWy1yWrrcmg1qNVY
   vsKg/iyOJlUYcSe4byS7rZ/EZ9jGz2hAfhMornCZ+jkeRpo3lJfgCkCoe
   kqEsfZK0xuLQMNLC1mzvMzNYdygZkWq5/M+Ad1JVZi9ljkUmTbiaR1W67
   w2L5K1GEgMgI1A4PuzlaIXFdISMsVBi+Y9f63SRcVJGYXuTB+FYnhkf2M
   trmFkaEJ4M5XaKhJ1VNv4rtVGUYLpngXGxxt3arRTswOPSiUIyRWXZkL+
   If+DW/lGmDDPf5iv5GXCP/LNhXgak/58Zwe2Pyw5dELOyEXUuU8ekUQkJ
   g==;
X-CSE-ConnectionGUID: McmDtGb/SiqG2878JyiYNg==
X-CSE-MsgGUID: ZyiwbU8QROm0eivM0vYXcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="243842550"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="243842550"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa7.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:00:54 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 755A11C01683;
	Thu, 10 Dec 2026 14:00:55 +0000 (UTC)
Received: from az2nlsmom4.fujitsu.com (unknown [10.150.26.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 2BBD218002D4;
	Thu, 10 Dec 2026 14:00:55 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2nlsmom4.fujitsu.com (Postfix) with SMTP id D7D7D2005D13;
	Thu, 10 Dec 2026 14:00:46 +0000 (UTC)
Date: Thu, 10 Dec 2026 23:00:45 +0900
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
Subject: Re: [PATCH v7 07/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
Message-ID: <axqwRv-Ahg7d5Xmo@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-8-steven.price@arm.com>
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
In-Reply-To: <20261210110722.31693-8-steven.price@arm.com>

On 12/10 11:07, Steven Price wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> The upper half of a Realm's IPA space aliases its lower, protected half.
> Restrict memslots to the lower half so a memslot cannot be created in
> the shared alias.
> 
> Keep the existing post-creation move/delete restriction scoped to pKVM.
> Protected VMs, including Realms, continue to reject dirty logging and
> read-only memslots.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>
