Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.139.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401841;
	b=wDVQRGkbLK5+ff69vSR50Cr1d98IwSU/wb5fULOz4rw/av7OfONRTrn9UZcvbGd3+aGl
	 cZQdItekmyAtSyUd5JkJNz9J/Ch0UPkOU+6wSlQ5RlNQXd4wPe/+JpPHlHmIKTJixxUkV
	 Go9h7yB72yS5jYDm/aA0UN9titYJO2p0gPOGBwzcq96kQXptlCEec2TuHIQiAk8DVTEyb
	 3R/IVJeWH7v8f4xpJdiStcxNHsFucj5jqGUZeksODFYlHgVsyhjHjWESbYSGIpjzgZ36/
	 FUxLkiBAUg16Nwh+86EJmW/8Yoa6QVZwpdyxhkyDZbYWToo387u2+sIX6bCUqWa98dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401841;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UqgY/S/CII1hYd7eTHXkxoUDpPi6QdSqNRpJEbDwAmI=;
	b=fncxI8I+iWYF5+eEHyAhQSeVESPtwBwgThEihqD+5nRT8pt8vs4ZA5TFerkoQiL6KXpg
	 HTU8UDDbEZWhZGxIv0kIcNIfaJ/oY8m8sOnIZm9SJ1/moYkX9XH+68PV8E4m7rS3lhgL2
	 Ml7/AdPfSQbjDl6YacRstDBDlXUzVvI970S5W1fM+vFzdOyM/l++evZnQMp5s+/N2G/64
	 9tmA+xeGhVDwB3khYmJh437gR3BJuXj2YEIFKZZ/0BQT+kghqhdTArfYJJbTE8RojgnyE
	 61/itOOd44yuiFOTIYHXqapImwbotu8DpH9VJzEoN9mpn47dmyNvPZL8LBQX5vPEKlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=re6VLkBo;
	arc=none smtp.remote-ip=68.232.139.117
Received: from esa4.hc1455-7.c3s2.iphmx.com (esa4.hc1455-7.c3s2.iphmx.com [68.232.139.117])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A30606A32C;
	Fri,  4 Dec 2026 16:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A30606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=re6VLkBo
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796401841; x=1827937841;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=O9VCqfnqp1KR49/0ycSlL/UoyB79FAbUzfF8e5jGYow=;
  b=re6VLkBoPYmqfjPCSEhT/K4OUvE6+VTvDs4gil/C8BkNxSW4CO2uUMk7
   tHuUnC7G4LRtalNEtsuJjJEc/Xcau653zDRu2owB8RhcuIbE3dLyRdxYY
   oP3VbgSPFuAdMflgLdjByb/Y7OHJUkS4Y3w46ndW4ZEDJQYnkUL8rmgIw
   C1gxD8SS3aOz9PxsPj6t0i2pgt+EuzKqD681XxrQrdRjd034KM8gpeTLn
   Z1M1YhUqYCPRBFnQoaAcWdVsHhj3KGnO115WHzHkvSdzQwVKwTWDtN8y6
   SSY3vcmIHtSJbpIhtLZom+sjRJC+U9cNuzvNJ6flntr+zbTSHA58TQd+5
   g==;
X-CSE-ConnectionGUID: oVmM9CDxTUmZgUwySaUBSg==
X-CSE-MsgGUID: 2fz7y6kpS96Q8eVvv90R/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="263814081"
X-IronPort-AV: E=Sophos;i="6.29,78,1794841200"; 
   d="scan'208";a="263814081"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa4.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:30:39 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 18FCAC05C59;
	Fri,  4 Dec 2026 16:30:39 +0000 (UTC)
Received: from az2uksmom2.o.css.fujitsu.com (unknown [10.151.22.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id CA47A1400608;
	Fri,  4 Dec 2026 16:30:38 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.23.61])
	by az2uksmom2.o.css.fujitsu.com (Postfix) with SMTP id 2319B14063A9;
	Fri,  4 Dec 2026 16:30:30 +0000 (UTC)
Date: Sat, 5 Dec 2026 01:30:22 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH v6 00/11] KVM: arm64: CCA: Prepare Realm memory management
Message-ID: <axLnQQFSSNMOM03U@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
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
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>

On 12/04 11:57, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions.
> 
> The patches introduce internal Realm VM state, prepare Realm stage-2
> setup and teardown, and provide RTT mapping and invalidation helpers.
> Realm memslots are restricted to the lower half of the IPA space because
> the protected and shared halves alias each other. The final patch
> connects the helpers to KVM's stage-2 MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

Hi Steve,

As usual, I've tested the v6 integration branch on our FUJITSU-MONAKA
hardware and confirmed that a Realm VM booted successfully. I also
tested it by building the Linux kernel inside the VM. No issues observed
so far.

For the series:
Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks,
Kohei
