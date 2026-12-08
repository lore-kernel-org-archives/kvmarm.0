Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770549;
	b=gVIcPke7S8zmTaDSwu2etGJCD1V3TvWHHzexBJyhfdqYoBrxL/R6S2Ma1Y4PF2npTxEP
	 os7lqam3NjBh40CINkPwdsOEj2gRS4A7Tsg7H0jG1GitMiRTeyjau2ne1SGGQ7po+/jZM
	 /uQVYuzEZLVHz/uKj1dyE9Qd0l5Jed8GjZ6dYlcOg1RRZvU79Srvs//IlVbJVPO6JGOPp
	 eyrAYtnyajoX5xzRedpZCAAsfpyA+HiOwxe86rEJ8yl0AIZd7BK2qXUBU/+EPV+aYkys1
	 4qdvSlNHJrh1cZJXKhdUiePG0wlVCrzB41iCxlRVkP+oVKYdxYoQAaXBAkgffowWtNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
	b=iHtxtNV6OF4M6KRf5yhJ7oX5Ak1cbanuZweXmKdODTFUZvM4h2y1CVaSPnwq79X9EE7v
	 W1Kt53kPqZ7GvhhrepIgds0EcD1qhqSw/3Vmg1UOSu6YeeZL3do+3vhwxeH4f4rWgNYW0
	 znnBNjP9huUkrvYAR/xPxjOWKFb2zr4KHxAcbvn9sQyEfOF+696Pk4R/FR632N/VRUjnJ
	 +hR9x/mkjRwFGqgR79qSPt4bXWkmJUCEL8caQMW82UIJn6MzrR7FaxkG+t9/t/CFwkhN4
	 6ANP70DPwKYzVJTRLjV/I7Ll6lWfwRrYDwoIJAS+mkOTC4FgkDSVqjbtngm8idQ/W0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fxj+OEpC;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D4A606A32D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 22:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D4A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fxj+OEpC
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57eb946e261so251166b6e.0
        for <kvmarm@lists.linux.dev>; Tue, 08 Dec 2026 14:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796770548; x=1797375348; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
        b=fxj+OEpC7mGej7fB13oe0p+8raeLxzfmv0y+9RmfwlsAiFG8YzJXvrxjn6JRBOkS5S
         jvWLM6wbffYdzuyViY2PjYz94o067drxognW3khMSenkNKvogfUkQg2B7eJh1IGhr5yE
         Oc3IMm/dx+9BOjVj1/JvEktFFk6RIGlMagBUOv58aoQ9rxbzm8gBd4VrBpmn03SxzwfN
         A2Gf9ZNg9LYbDJVKrL/DUYaASPw6s4qKxyCNR5onTeph8XiyGYxvdKYxqNRlrVpVYnBs
         Roi4f5cEOR4wZo9RFpFHi9GburN0hPzgrp/OGMbTJVz3X907NuymMhiA0XSkwsXBD593
         /2hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770548; x=1797375348;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
        b=yPztKMwVErwJIJUEDARvbPYsDt99ft2a5QxjYwHvgq13Vy6FTpCmnbGFu7UXIl32No
         hcYIojF8Y2xAbahT0RMRToRdP2LIuTmonvQfToHO8RzD7XGEK5aGdkHpQXNUrRF7Q7YD
         5xBw4q8Pa5+KsX9a391MP2ylMIc9veFmTeS0yu60SvTImYPzEWG83gx7kth6O8IlzfDa
         F6YyCeyefIbEn2hhY00qaRM23ZoRjO2RU+CxwCkYxbsnijHePjSe4XNwOlWBjQixYhrx
         fN8kvHLY96kkY2hPlFxXKwkxz5HhOsn2ybGTHuwoOm1N5H64b+EW0gmGPeUYTz5soeZC
         P9Wg==
X-Forwarded-Encrypted: i=1; AL+hErHqt90dEhUWrzObx+VbLRrBD4u56sN/W8MSs06sTVRfwi5+Q3bZ+uK0SSu3beWLaksaUpOGnqQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9tJo4Ncgu7Wh/ooKejRqeqqtjSHVwMDGwKBUZk1HQNKnUSgDPg
	+Rd3BbutApu0emQY4OqhdkkMT+KTtB91bGrcW/89e7IOYs+8ggZUXjmspaM+vu+AVH51EJsPlxt
	8gLuwL3vFLC/wGAie7DgPQZVnwQ==
X-Received: from iloo12-n2.prod.google.com ([2002:a05:6e02:610c:20b0:54e:9044:5802])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d2:b0:4f5:6c14:7978 with SMTP id 5614622812f47-57f93d9dce7mr705209b6e.24.1796770548100;
 Tue, 08 Dec 2026 14:55:48 -0800 (PST)
Date: Tue,  8 Dec 2026 22:55:47 +0000
In-Reply-To: <mfvprh56loblfqsot66kotvzndefpgrmk2cothbqzy7h464u4o@ogfvewmkuh4j>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202001335.2306714-1-coltonlewis@google.com>
 <20261202001335.2306714-3-coltonlewis@google.com> <mfvprh56loblfqsot66kotvzndefpgrmk2cothbqzy7h464u4o@ogfvewmkuh4j>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208225547.981407-1-coltonlewis@google.com>
Subject: Re: [PATCH v3 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:12:04AM +0000, Wei-Lin Chang wrote:
> A local AI review spotted we can query just the starting point to avoid
> ranges that have a different start. So:
>
> > +	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
> > +					     mapping->nested.start,
> > +					     mapping->nested.last);
>
> 					     mapping->nested.start here
>
> > +	     node;
> > +	     node = interval_tree_iter_next(node, mapping->nested.start,
> > +					    mapping->nested.last)) {
>
> 					    mapping->nested.start here
>
> I think it is correct.

Yes, mapping->nested.start <= mapping->nested.last even with the MMU
index tag bits, so querying just the start still hits every exact
duplicate while skipping entries that start later. I will update both
iterator calls in v4.
