Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736401;
	b=0xQvKjVxMdhIBuqT366JXrPJPFfLMABptbIIMMZzukeoOeIYQ+1WYJBpcIVvbrEX9h8s
	 4F3rGVA4VMCBcPwFUvg8bzrqlWAzHlnwfOtFnfvSDaie4PxWiIX1Hbmg7p/Wsde8eQY4C
	 pEC9/4UHSuYxwk0hb3OldtI+hSY1V0nG6XsZ5hTRLIZkLQMM5arcC5nsw28S2KdwR7C88
	 LBzdLFaW+KJrX3R2W4Lm03gkRL/c9Y0W6N24W0G5fHgasMNMXT+Bjaq5X6QCWEef+nBv6
	 ieK3V5esqebCvMW31Q0BEl+zV7k1p0Skys3Ys4lIHge9F/RQPCa/1v2GzErBgEAERUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736401;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Language:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=dL9q3HaziSe9FbHQps8HA9s4YJWqcqPmIwrRWy4UF08=;
	b=hMNP2RoZF6Ze5jgvZRQ0zBqWyaC2SpyqtrPBQQkYGmMTeasYrSNcukQYDlYKb8mqgXB1
	 cA9eWl+n7Sd96VmaGlheMTJGpz+zl+ZsvnM/dlL3tTB1153doZR8f9wuW/wOuESneTxGS
	 oSBOALTT0i1MfUxjL/Aso5tIvTYAJdkDEvR++dQ8rn0+TB0pDceY60TGNt6W94ii+7XlC
	 W1BYEnZXBWqyLRGYFhpUDO1UA2yTZmiVxu0A2NDFyS9SpHH4a8YI3TipmznWYv9s1dbt4
	 TWtfJAXGQRxUHkSjsB7j1Y/5xJwG1NlRIvISFHt0sDwR6h8O7sbxAK5Ba8geUT0LQ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ODy3HyeM;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6EA606A32D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 13:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ODy3HyeM
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=dL9q3HaziSe9FbHQps8HA9s4YJWqcqPmIwrRWy4UF08=;
	b=ODy3HyeMejr9cTs/bqJrU6rkrdLHLcZjUd6SbhK60V5NMixCxX3WwmIMMXbI359/J22RU0YeM
	/QqgwxwA5lxFBwQbXVD55skqrPEu8Zy89MBe2ap4hxYIL8tafz4ny9mrhQdYzWt+cDWOnpEa1cj
	iPwN1/BqkEN/zxb00MCUelc=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jkKTH2LsrzRhTn;
	Tue,  8 Dec 2026 21:25:07 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id BC1AD2017D;
	Tue,  8 Dec 2026 21:26:35 +0800 (CST)
Received: from [10.174.178.219] (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 21:26:34 +0800
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <cad2ab15-8059-41ef-8b4e-6f5ebb0f143c@huawei.com>
Date: Tue, 8 Dec 2026 21:26:33 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208130904.643-3-yuzenghui@huawei.com>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemo200006.china.huawei.com (7.152.185.252)

On 2026/12/8 21:09, Zenghui Yu wrote:
> @@ -317,9 +313,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs_chip_data *irs_data)
>  	 * number of IDs.
>  	 *
>  	 * For 1-level tables, we should support a number of bits that
> -	 * is >= min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
> -	 * the level 1-table gets too large and its memory allocation
> -	 * may fail.
> +	 * is >= min_lpi_id_bits but default to LPI_ID_BITS_LINEAR to keep
> +	 * the table small. The worst case is checked at build time, see
> +	 * GICV5_IRS_LINEAR_MAX_ID_BITS.

s/GICV5_IRS_LINEAR_MAX_ID_BITS/GICV5_LINEAR_IST_ID_BITS_MAX/

My hands clearly need a fixup...
