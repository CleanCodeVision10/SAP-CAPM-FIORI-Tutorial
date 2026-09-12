const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    // Listen for the 'applyDiscount' action on the 'Books' entity
    this.on('applyDiscount', 'Books', async (req) => {
        // 1. Get the ID of the specific book from the request parameters
        const bookId = req.params[0];

        // 2. Get the input parameter we defined in the CDS
        const { discountPercent } = req.data;

        // Basic validation
        if (discountPercent <= 0 || discountPercent > 100) {
            return req.error(400, 'Discount must be between 1 and 100');
        }

        // 3. Fetch the current book to get its price
        const book = await SELECT.one.from(req.subject);
        if (!book) return req.error(404, `Book not found`);

        // 4. Calculate the new price
        const currentPrice = parseFloat(book.price);
        const discountMultiplier = (100 - discountPercent) / 100;
        const newPrice = (currentPrice * discountMultiplier).toFixed(2);

        // 5. Update the database
        await UPDATE(req.subject).with({ price: newPrice });

        // 6. Return the updated record
        return await SELECT.one.from(req.subject);
    });

});